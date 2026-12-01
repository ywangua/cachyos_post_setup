echo "=========================================="
echo "== Install Common Apps                  =="
echo "=========================================="
read -r -s -n 1 -P "Press any key to continue..."
# install paru and update system
shelly paru
paru -Syu
# install google chrome
paru -Sy --noconfirm google-chrome
# install apps for writing
paru -Sy --noconfirm libreoffice-fresh jdk-openjdk visual-studio-code-bin zotero quarto-cli typst texlive-basic texlive-latex texlive-latexrecommended texlive-latexextra texlive-fontsrecommended texlive-binextra texlive-plaingeneric texlive-fontsextra wps-office-cn ttf-fangzheng ttf-ms-fonts hunspell hunspell-en_us espanso-wayland
# install apps for figure/image processing/preparing
paru -Sy --noconfirm gimp inkscape fiji-bin
# install apps for coding/data analysis
paru -Sy --noconfirm uv rust ffmpeg
# install apps for reading / signing
paru -Sy --noconfirm cpdf-bin readest xournalpp okular pdfarranger zathura zathura-pdf-mupdf pdfcraft-bin
# chinese input
paru -Sy --noconfirm fcitx5 fcitx5-configtool fcitx5-rime rime-luna-pinyin fcitx5-im fcitx5-qt fcitx5-gtk
# other apps / utils
paru -Sy --noconfirm zoom plasma-camera obs-studio openboard
paru -Sy --noconfirm rclone github-desktop btop htop 7zip goldendict-ng globus-connect-personal rustdesk-bin localsend cliamp-bin
# printer support
paru -Sy --noconfirm cups cups-filters cups-pdf print-manager system-config-printer
sudo systemctl enable --now cups.service
# install texmaths for libreoffice
wget -O TexMaths.oxt https://extensions.libreoffice.org/assets/downloads/1236/1772387337/TexMaths-0.52.6.oxt
unopkg add ./TexMaths.oxt
rm ./TexMaths.oxt
# set up wps-zotero
git clone https://github.com/RajaSunrise/wps-zotero.git
cd wps-zotero
python3 install.py
python3 proxy.py
cd ..

# set up clipboard for zathura
mkdir -p ~/.config/zathura
echo "set selection-clipboard clipboard" >> ~/.config/zathura/zathurarc

# config firewall for localsend
sudo ufw allow 53317/tcp
sudo ufw allow 53317/udp
sudo ufw reload

echo "=========================================="
echo "== Set Up Box via rclone                =="
echo "==    Follow the instructions             "
echo "=========================================="
mkdir ~/bin
mkdir ~/Box
cp ./boxmount ~/bin
cp ./boxunmount ~/bin
chmod +x ~/bin/boxmount
chmod +x ~/bin/boxunmount
read -r -s -n 1 -P "Press any key to continue..."
# set up Box via rclone
rclone config


echo "=========================================="
echo "== Set Up Chinese Input Method          =="
echo "==    1) Virtual Keyboard => Wayland Launcher"
echo "==    2) Input Method => Add Input Method (Rime) => Configure global options"
echo "==    3) Set to Simplified Chinese (add 'reset: 1' to 'name: simplifcation' in the switches section)"
echo "=========================================="
read -r -s -n 1 -P "When 2) is completed, press any key to continue..."
# set up Chinese Input Method
vim ~/.local/share/fcitx5/rime/build/luna_pinyin.schema.yaml

echo "=========================================="
echo "== Set Up Zotero Profile (manually)     =="
echo "==    1) open Zotero and quit"
echo "==    2) copy and paste profile file and folder into ~/.zotero/zotero/"
echo "==    1) open Zotero again and sync"
echo "=========================================="
read -r -s -n 1 -P "Press any key to continue..."

echo "=========================================="
echo "=============    DONE   =================="
echo "=========================================="
read -r -s -n 1 -P "Press any key to continue..."
