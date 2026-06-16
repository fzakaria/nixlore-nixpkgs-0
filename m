From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: migrate trivial overrides to by-name
Date: Tue, 16 Jun 2026 07:48:32 +0000
Message-ID: <532221.patch.7c4e6219a6c9@nixpkgs.nixlore.dev>
In-Reply-To: <532221@nixpkgs.nixlore.dev>
References: <532221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532221/commits/7c4e6219a6c9e147f8d55cf9a78b53db737d59d3
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially migrated using an AI-generated script,
then manually checked and modified as necessary.

Assisted-by: Claude Sonnet 4.6
---
 pkgs/by-name/_7/_7zz-rar/package.nix          |  13 +-
 pkgs/by-name/ac/acl2-minimal/package.nix      |  11 +
 .../ad/adaptivecppWithCuda/package.nix        |  11 +
 .../ad/adaptivecppWithRocm/package.nix        |  11 +
 pkgs/by-name/ad/adwaita-qt6/package.nix       |  11 +
 pkgs/by-name/al/alice-tools-qt5/package.nix   |  11 +
 pkgs/by-name/al/alice-tools-qt6/package.nix   |  11 +
 pkgs/by-name/ap/appimageupdate-qt/package.nix |  11 +
 pkgs/by-name/ar/arduino/package.nix           |  11 +
 pkgs/by-name/ar/arpack-mpi/package.nix        |  11 +
 pkgs/by-name/au/audacious/package.nix         |  11 +
 pkgs/by-name/ba/bambootracker-qt6/package.nix |  11 +
 pkgs/by-name/bl/blas-ilp64/package.nix        |  11 +
 pkgs/by-name/bo/bogofilter-db/package.nix     |  15 +
 pkgs/by-name/bo/bogofilter-sqlite/package.nix |  15 +
 pkgs/by-name/bo/boinc-headless/package.nix    |  11 +
 pkgs/by-name/bo/botanEsdm/package.nix         |  11 +
 pkgs/by-name/bo/bozohttpd-minimal/package.nix |  11 +
 pkgs/by-name/bt/btop-cuda/package.nix         |  11 +
 pkgs/by-name/bt/btop-rocm/package.nix         |  11 +
 pkgs/by-name/ca/cameractrls-gtk3/package.nix  |  11 +
 pkgs/by-name/ca/cameractrls-gtk4/package.nix  |  11 +
 pkgs/by-name/co/codeblocksFull/package.nix    |  11 +
 pkgs/by-name/co/colmapWithCuda/package.nix    |  11 +
 pkgs/by-name/co/colord-gtk4/package.nix       |  11 +
 pkgs/by-name/da/davix-copy/package.nix        |  11 +
 pkgs/by-name/db/dblatexFull/package.nix       |  11 +
 pkgs/by-name/dd/ddnet-server/package.nix      |  11 +
 .../dm/dmenu-rs-enable-plugins/package.nix    |  11 +
 pkgs/by-name/do/docker-client/package.nix     |  11 +
 pkgs/by-name/ep/eprover-ho/package.nix        |  11 +
 pkgs/by-name/fa/factorio-demo/package.nix     |  11 +
 pkgs/by-name/fa/factorio-headless/package.nix |  11 +
 .../by-name/fa/factorio-space-age/package.nix |  11 +
 pkgs/by-name/fc/fceux-qt5/package.nix         |  11 +
 pkgs/by-name/fc/fceux-qt6/package.nix         |  11 +
 pkgs/by-name/ff/fftwLongDouble/package.nix    |  11 +
 pkgs/by-name/ff/fftwMpi/package.nix           |  11 +
 pkgs/by-name/ff/fftwSinglePrec/package.nix    |  11 +
 pkgs/by-name/fi/firewalld-gui/package.nix     |  11 +
 pkgs/by-name/fl/fluffychat-web/package.nix    |  11 +
 pkgs/by-name/ga/gawkInteractive/package.nix   |  11 +
 pkgs/by-name/gd/gdbHostCpuOnly/package.nix    |  11 +
 .../ge/geoclue2-with-demo-agent/package.nix   |  11 +
 pkgs/by-name/gh/ghdl-gcc/package.nix          |  11 +
 pkgs/by-name/gh/ghdl-llvm/package.nix         |  11 +
 pkgs/by-name/gh/ghdl-mcode/package.nix        |  11 +
 pkgs/by-name/gi/giac-with-xcas/package.nix    |  11 +
 pkgs/by-name/gm/gmpxx/package.nix             |  11 +
 pkgs/by-name/go/go2tv-lite/package.nix        |  11 +
 pkgs/by-name/gp/gparted-full/package.nix      |  11 +
 pkgs/by-name/gp/gpm-ncurses/package.nix       |  11 +
 .../by-name/gr/graphicsmagick_q16/package.nix |  11 +
 .../by-name/gr/gridcoin-researchd/package.nix |  11 +
 .../gr/gruppled-white-cursors/package.nix     |  11 +
 .../gruppled-white-lite-cursors/package.nix   |  11 +
 pkgs/by-name/hi/highfive-mpi/package.nix      |  15 +
 pkgs/by-name/hp/hplipWithPlugin/package.nix   |  11 +
 pkgs/by-name/ht/htop-vim/package.nix          |  11 +
 pkgs/by-name/in/inspircdMinimal/package.nix   |  11 +
 pkgs/by-name/ja/jackmix_jack1/package.nix     |  15 +
 .../js/jsoncppSecureMemory/package.nix        |  11 +
 pkgs/by-name/ka/kanata-with-cmd/package.nix   |  11 +
 pkgs/by-name/la/lagrange-tui/package.nix      |  11 +
 pkgs/by-name/la/lapack-ilp64/package.nix      |  11 +
 pkgs/by-name/li/libastyle/package.nix         |  11 +
 pkgs/by-name/li/libdbusmenu-gtk3/package.nix  |  11 +
 pkgs/by-name/li/libjack2/package.nix          |  11 +
 pkgs/by-name/li/libjpeg8/package.nix          |  11 +
 pkgs/by-name/li/libkrun-sev/package.nix       |  11 +
 pkgs/by-name/li/libkrun-tdx/package.nix       |  11 +
 pkgs/by-name/li/libnma-gtk4/package.nix       |  11 +
 pkgs/by-name/li/libportal-gtk3/package.nix    |  11 +
 pkgs/by-name/li/libportal-gtk4/package.nix    |  11 +
 pkgs/by-name/li/libportal-qt5/package.nix     |  11 +
 pkgs/by-name/li/libportal-qt6/package.nix     |  11 +
 pkgs/by-name/li/libubox-nossl/package.nix     |  11 +
 pkgs/by-name/li/libva/package.nix             |  11 +
 pkgs/by-name/li/libxcrypt-legacy/package.nix  |  11 +
 pkgs/by-name/li/libzint/package.nix           |  11 +
 pkgs/by-name/li/lightdm_qt/package.nix        |  11 +
 pkgs/by-name/li/limine-full/package.nix       |  11 +
 .../li/linux-router-without-wifi/package.nix  |  11 +
 pkgs/by-name/lk/lklWithFirewall/package.nix   |  11 +
 pkgs/by-name/ls/lshw-gui/package.nix          |  11 +
 pkgs/by-name/lu/luabind_luajit/package.nix    |  15 +
 pkgs/by-name/lu/luanti-client/package.nix     |  11 +
 pkgs/by-name/lu/luanti-server/package.nix     |  11 +
 pkgs/by-name/ma/mariadb-embedded/package.nix  |  11 +
 pkgs/by-name/me/mercurialFull/package.nix     |  11 +
 .../by-name/mi/miniupnpd-nftables/package.nix |  11 +
 pkgs/by-name/mk/mkosi-full/package.nix        |  11 +
 pkgs/by-name/mt/mtr-gui/package.nix           |  11 +
 pkgs/by-name/ne/nest-mpi/package.nix          |  11 +
 pkgs/by-name/ne/neuron-mpi/package.nix        |  11 +
 pkgs/by-name/ni/nix-info-tested/package.nix   |  11 +
 .../nv/nv-codec-headers-10/package.nix        |  11 +
 .../nv/nv-codec-headers-11/package.nix        |  11 +
 .../nv/nv-codec-headers-12/package.nix        |  11 +
 .../by-name/nv/nv-codec-headers-9/package.nix |  11 +
 .../op/open-vm-tools-headless/package.nix     |  11 +
 pkgs/by-name/op/openblasCompat/package.nix    |  11 +
 pkgs/by-name/op/opensplatWithCuda/package.nix |  11 +
 pkgs/by-name/op/opensplatWithRocm/package.nix |  11 +
 pkgs/by-name/op/ophcrack-cli/package.nix      |  11 +
 pkgs/by-name/op/opnplug/package.nix           |  11 +
 pkgs/by-name/p4/p4est-dbg/package.nix         |  11 +
 pkgs/by-name/p4/p4est-sc-dbg/package.nix      |  11 +
 .../pg/pgadmin4-desktopmode/package.nix       |  11 +
 pkgs/by-name/pi/pinegrow6/package.nix         |  11 +
 pkgs/by-name/pm/pmars-x11/package.nix         |  11 +
 pkgs/by-name/po/pokerth-server/package.nix    |  11 +
 .../qb/qbittorrent-enhanced-nox/package.nix   |  11 +
 pkgs/by-name/qb/qbittorrent-nox/package.nix   |  11 +
 pkgs/by-name/qm/qmplay2-qt5/package.nix       |  11 +
 pkgs/by-name/qm/qmplay2-qt6/package.nix       |  11 +
 pkgs/by-name/ra/raxml-mpi/package.nix         |  11 +
 pkgs/by-name/re/recoll-nox/package.nix        |  11 +
 pkgs/by-name/rs/rstudio-server/package.nix    |  11 +
 .../rs/rstudioServerWrapper/package.nix       |  15 +
 .../rust-jemalloc-sys-unprefixed/package.nix  |  11 +
 pkgs/by-name/ru/rusty-psn-gui/package.nix     |  11 +
 pkgs/by-name/se/seabios-coreboot/package.nix  |  11 +
 pkgs/by-name/se/seabios-csm/package.nix       |  11 +
 pkgs/by-name/se/seabios-qemu/package.nix      |  11 +
 pkgs/by-name/st/strongswanNM/package.nix      |  11 +
 pkgs/by-name/st/strongswanTNC/package.nix     |  11 +
 pkgs/by-name/st/strongswanTPM/package.nix     |  11 +
 .../by-name/su/supercollider_scel/package.nix |  11 +
 pkgs/by-name/sw/swi-prolog-gui/package.nix    |  11 +
 pkgs/by-name/sy/synergyWithoutGUI/package.nix |  11 +
 pkgs/by-name/te/teeworlds-server/package.nix  |  11 +
 pkgs/by-name/te/testdisk-qt/package.nix       |  11 +
 .../by-name/te/texinfoInteractive/package.nix |  11 +
 pkgs/by-name/tr/trackma-curses/package.nix    |  11 +
 pkgs/by-name/tr/trackma-gtk/package.nix       |  11 +
 pkgs/by-name/tr/trackma-qt/package.nix        |  11 +
 pkgs/by-name/tr/trilinos-mpi/package.nix      |  11 +
 pkgs/by-name/tr/truecrack-cuda/package.nix    |  11 +
 pkgs/by-name/tt/ttfautohint-nox/package.nix   |  11 +
 .../uu/uutils-coreutils-noprefix/package.nix  |  11 +
 pkgs/by-name/va/vanillara/package.nix         |  11 +
 pkgs/by-name/va/vaultwarden-mysql/package.nix |  11 +
 .../va/vaultwarden-postgresql/package.nix     |  11 +
 .../vc/vcpkg-tool-unwrapped/package.nix       |  11 +
 pkgs/by-name/vl/vlc-bin-universal/package.nix |  11 +
 pkgs/by-name/vt/vtkWithQt6/package.nix        |  11 +
 pkgs/by-name/wa/waydroid-nftables/package.nix |  11 +
 pkgs/by-name/wi/wireshark-cli/package.nix     |  11 +
 pkgs/by-name/xg/xgboostWithCuda/package.nix   |  11 +
 pkgs/by-name/ya/yarn-berry_3/package.nix      |  11 +
 pkgs/by-name/ya/yarn-berry_4/package.nix      |  11 +
 pkgs/by-name/ze/zeroc-ice-cpp11/package.nix   |  11 +
 pkgs/top-level/all-packages.nix               | 264 ------------------
 154 files changed, 1705 insertions(+), 268 deletions(-)
 create mode 100644 pkgs/by-name/ac/acl2-minimal/package.nix
 create mode 100644 pkgs/by-name/ad/adaptivecppWithCuda/package.nix
 create mode 100644 pkgs/by-name/ad/adaptivecppWithRocm/package.nix
 create mode 100644 pkgs/by-name/ad/adwaita-qt6/package.nix
 create mode 100644 pkgs/by-name/al/alice-tools-qt5/package.nix
 create mode 100644 pkgs/by-name/al/alice-tools-qt6/package.nix
 create mode 100644 pkgs/by-name/ap/appimageupdate-qt/package.nix
 create mode 100644 pkgs/by-name/ar/arduino/package.nix
 create mode 100644 pkgs/by-name/ar/arpack-mpi/package.nix
 create mode 100644 pkgs/by-name/au/audacious/package.nix
 create mode 100644 pkgs/by-name/ba/bambootracker-qt6/package.nix
 create mode 100644 pkgs/by-name/bl/blas-ilp64/package.nix
 create mode 100644 pkgs/by-name/bo/bogofilter-db/package.nix
 create mode 100644 pkgs/by-name/bo/bogofilter-sqlite/package.nix
 create mode 100644 pkgs/by-name/bo/boinc-headless/package.nix
 create mode 100644 pkgs/by-name/bo/botanEsdm/package.nix
 create mode 100644 pkgs/by-name/bo/bozohttpd-minimal/package.nix
 create mode 100644 pkgs/by-name/bt/btop-cuda/package.nix
 create mode 100644 pkgs/by-name/bt/btop-rocm/package.nix
 create mode 100644 pkgs/by-name/ca/cameractrls-gtk3/package.nix
 create mode 100644 pkgs/by-name/ca/cameractrls-gtk4/package.nix
 create mode 100644 pkgs/by-name/co/codeblocksFull/package.nix
 create mode 100644 pkgs/by-name/co/colmapWithCuda/package.nix
 create mode 100644 pkgs/by-name/co/colord-gtk4/package.nix
 create mode 100644 pkgs/by-name/da/davix-copy/package.nix
 create mode 100644 pkgs/by-name/db/dblatexFull/package.nix
 create mode 100644 pkgs/by-name/dd/ddnet-server/package.nix
 create mode 100644 pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix
 create mode 100644 pkgs/by-name/do/docker-client/package.nix
 create mode 100644 pkgs/by-name/ep/eprover-ho/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-demo/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-headless/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-space-age/package.nix
 create mode 100644 pkgs/by-name/fc/fceux-qt5/package.nix
 create mode 100644 pkgs/by-name/fc/fceux-qt6/package.nix
 create mode 100644 pkgs/by-name/ff/fftwLongDouble/package.nix
 create mode 100644 pkgs/by-name/ff/fftwMpi/package.nix
 create mode 100644 pkgs/by-name/ff/fftwSinglePrec/package.nix
 create mode 100644 pkgs/by-name/fi/firewalld-gui/package.nix
 create mode 100644 pkgs/by-name/fl/fluffychat-web/package.nix
 create mode 100644 pkgs/by-name/ga/gawkInteractive/package.nix
 create mode 100644 pkgs/by-name/gd/gdbHostCpuOnly/package.nix
 create mode 100644 pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix
 create mode 100644 pkgs/by-name/gh/ghdl-gcc/package.nix
 create mode 100644 pkgs/by-name/gh/ghdl-llvm/package.nix
 create mode 100644 pkgs/by-name/gh/ghdl-mcode/package.nix
 create mode 100644 pkgs/by-name/gi/giac-with-xcas/package.nix
 create mode 100644 pkgs/by-name/gm/gmpxx/package.nix
 create mode 100644 pkgs/by-name/go/go2tv-lite/package.nix
 create mode 100644 pkgs/by-name/gp/gparted-full/package.nix
 create mode 100644 pkgs/by-name/gp/gpm-ncurses/package.nix
 create mode 100644 pkgs/by-name/gr/graphicsmagick_q16/package.nix
 create mode 100644 pkgs/by-name/gr/gridcoin-researchd/package.nix
 create mode 100644 pkgs/by-name/gr/gruppled-white-cursors/package.nix
 create mode 100644 pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix
 create mode 100644 pkgs/by-name/hi/highfive-mpi/package.nix
 create mode 100644 pkgs/by-name/hp/hplipWithPlugin/package.nix
 create mode 100644 pkgs/by-name/ht/htop-vim/package.nix
 create mode 100644 pkgs/by-name/in/inspircdMinimal/package.nix
 create mode 100644 pkgs/by-name/ja/jackmix_jack1/package.nix
 create mode 100644 pkgs/by-name/js/jsoncppSecureMemory/package.nix
 create mode 100644 pkgs/by-name/ka/kanata-with-cmd/package.nix
 create mode 100644 pkgs/by-name/la/lagrange-tui/package.nix
 create mode 100644 pkgs/by-name/la/lapack-ilp64/package.nix
 create mode 100644 pkgs/by-name/li/libastyle/package.nix
 create mode 100644 pkgs/by-name/li/libdbusmenu-gtk3/package.nix
 create mode 100644 pkgs/by-name/li/libjack2/package.nix
 create mode 100644 pkgs/by-name/li/libjpeg8/package.nix
 create mode 100644 pkgs/by-name/li/libkrun-sev/package.nix
 create mode 100644 pkgs/by-name/li/libkrun-tdx/package.nix
 create mode 100644 pkgs/by-name/li/libnma-gtk4/package.nix
 create mode 100644 pkgs/by-name/li/libportal-gtk3/package.nix
 create mode 100644 pkgs/by-name/li/libportal-gtk4/package.nix
 create mode 100644 pkgs/by-name/li/libportal-qt5/package.nix
 create mode 100644 pkgs/by-name/li/libportal-qt6/package.nix
 create mode 100644 pkgs/by-name/li/libubox-nossl/package.nix
 create mode 100644 pkgs/by-name/li/libva/package.nix
 create mode 100644 pkgs/by-name/li/libxcrypt-legacy/package.nix
 create mode 100644 pkgs/by-name/li/libzint/package.nix
 create mode 100644 pkgs/by-name/li/lightdm_qt/package.nix
 create mode 100644 pkgs/by-name/li/limine-full/package.nix
 create mode 100644 pkgs/by-name/li/linux-router-without-wifi/package.nix
 create mode 100644 pkgs/by-name/lk/lklWithFirewall/package.nix
 create mode 100644 pkgs/by-name/ls/lshw-gui/package.nix
 create mode 100644 pkgs/by-name/lu/luabind_luajit/package.nix
 create mode 100644 pkgs/by-name/lu/luanti-client/package.nix
 create mode 100644 pkgs/by-name/lu/luanti-server/package.nix
 create mode 100644 pkgs/by-name/ma/mariadb-embedded/package.nix
 create mode 100644 pkgs/by-name/me/mercurialFull/package.nix
 create mode 100644 pkgs/by-name/mi/miniupnpd-nftables/package.nix
 create mode 100644 pkgs/by-name/mk/mkosi-full/package.nix
 create mode 100644 pkgs/by-name/mt/mtr-gui/package.nix
 create mode 100644 pkgs/by-name/ne/nest-mpi/package.nix
 create mode 100644 pkgs/by-name/ne/neuron-mpi/package.nix
 create mode 100644 pkgs/by-name/ni/nix-info-tested/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-10/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-11/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-12/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-9/package.nix
 create mode 100644 pkgs/by-name/op/open-vm-tools-headless/package.nix
 create mode 100644 pkgs/by-name/op/openblasCompat/package.nix
 create mode 100644 pkgs/by-name/op/opensplatWithCuda/package.nix
 create mode 100644 pkgs/by-name/op/opensplatWithRocm/package.nix
 create mode 100644 pkgs/by-name/op/ophcrack-cli/package.nix
 create mode 100644 pkgs/by-name/op/opnplug/package.nix
 create mode 100644 pkgs/by-name/p4/p4est-dbg/package.nix
 create mode 100644 pkgs/by-name/p4/p4est-sc-dbg/package.nix
 create mode 100644 pkgs/by-name/pg/pgadmin4-desktopmode/package.nix
 create mode 100644 pkgs/by-name/pi/pinegrow6/package.nix
 create mode 100644 pkgs/by-name/pm/pmars-x11/package.nix
 create mode 100644 pkgs/by-name/po/pokerth-server/package.nix
 create mode 100644 pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix
 create mode 100644 pkgs/by-name/qb/qbittorrent-nox/package.nix
 create mode 100644 pkgs/by-name/qm/qmplay2-qt5/package.nix
 create mode 100644 pkgs/by-name/qm/qmplay2-qt6/package.nix
 create mode 100644 pkgs/by-name/ra/raxml-mpi/package.nix
 create mode 100644 pkgs/by-name/re/recoll-nox/package.nix
 create mode 100644 pkgs/by-name/rs/rstudio-server/package.nix
 create mode 100644 pkgs/by-name/rs/rstudioServerWrapper/package.nix
 create mode 100644 pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix
 create mode 100644 pkgs/by-name/ru/rusty-psn-gui/package.nix
 create mode 100644 pkgs/by-name/se/seabios-coreboot/package.nix
 create mode 100644 pkgs/by-name/se/seabios-csm/package.nix
 create mode 100644 pkgs/by-name/se/seabios-qemu/package.nix
 create mode 100644 pkgs/by-name/st/strongswanNM/package.nix
 create mode 100644 pkgs/by-name/st/strongswanTNC/package.nix
 create mode 100644 pkgs/by-name/st/strongswanTPM/package.nix
 create mode 100644 pkgs/by-name/su/supercollider_scel/package.nix
 create mode 100644 pkgs/by-name/sw/swi-prolog-gui/package.nix
 create mode 100644 pkgs/by-name/sy/synergyWithoutGUI/package.nix
 create mode 100644 pkgs/by-name/te/teeworlds-server/package.nix
 create mode 100644 pkgs/by-name/te/testdisk-qt/package.nix
 create mode 100644 pkgs/by-name/te/texinfoInteractive/package.nix
 create mode 100644 pkgs/by-name/tr/trackma-curses/package.nix
 create mode 100644 pkgs/by-name/tr/trackma-gtk/package.nix
 create mode 100644 pkgs/by-name/tr/trackma-qt/package.nix
 create mode 100644 pkgs/by-name/tr/trilinos-mpi/package.nix
 create mode 100644 pkgs/by-name/tr/truecrack-cuda/package.nix
 create mode 100644 pkgs/by-name/tt/ttfautohint-nox/package.nix
 create mode 100644 pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix
 create mode 100644 pkgs/by-name/va/vanillara/package.nix
 create mode 100644 pkgs/by-name/va/vaultwarden-mysql/package.nix
 create mode 100644 pkgs/by-name/va/vaultwarden-postgresql/package.nix
 create mode 100644 pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix
 create mode 100644 pkgs/by-name/vl/vlc-bin-universal/package.nix
 create mode 100644 pkgs/by-name/vt/vtkWithQt6/package.nix
 create mode 100644 pkgs/by-name/wa/waydroid-nftables/package.nix
 create mode 100644 pkgs/by-name/wi/wireshark-cli/package.nix
 create mode 100644 pkgs/by-name/xg/xgboostWithCuda/package.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry_3/package.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry_4/package.nix
 create mode 100644 pkgs/by-name/ze/zeroc-ice-cpp11/package.nix

diff --git a/pkgs/by-name/_7/_7zz-rar/package.nix b/pkgs/by-name/_7/_7zz-rar/package.nix
index 5a1cf62bda75..e33a27d76f24 100644
--- a/pkgs/by-name/_7/_7zz-rar/package.nix
+++ b/pkgs/by-name/_7/_7zz-rar/package.nix
@@ -1,6 +1,11 @@
 {
   _7zz,
-}:
-_7zz.override {
-  enableUnfree = true;
-}
+  ...
+}@args:
+
+_7zz.override (
+  {
+    enableUnfree = true;
+  }
+  // removeAttrs args [ "_7zz" ]
+)
diff --git a/pkgs/by-name/ac/acl2-minimal/package.nix b/pkgs/by-name/ac/acl2-minimal/package.nix
new file mode 100644
index 000000000000..50cffded14e5
--- /dev/null
+++ b/pkgs/by-name/ac/acl2-minimal/package.nix
@@ -0,0 +1,11 @@
+{
+  acl2,
+  ...
+}@args:
+
+acl2.override (
+  {
+    certifyBooks = false;
+  }
+  // removeAttrs args [ "acl2" ]
+)
diff --git a/pkgs/by-name/ad/adaptivecppWithCuda/package.nix b/pkgs/by-name/ad/adaptivecppWithCuda/package.nix
new file mode 100644
index 000000000000..bc64b4532a1f
--- /dev/null
+++ b/pkgs/by-name/ad/adaptivecppWithCuda/package.nix
@@ -0,0 +1,11 @@
+{
+  adaptivecpp,
+  ...
+}@args:
+
+adaptivecpp.override (
+  {
+    cudaSupport = true;
+  }
+  // removeAttrs args [ "adaptivecpp" ]
+)
diff --git a/pkgs/by-name/ad/adaptivecppWithRocm/package.nix b/pkgs/by-name/ad/adaptivecppWithRocm/package.nix
new file mode 100644
index 000000000000..e77488e0ff01
--- /dev/null
+++ b/pkgs/by-name/ad/adaptivecppWithRocm/package.nix
@@ -0,0 +1,11 @@
+{
+  adaptivecpp,
+  ...
+}@args:
+
+adaptivecpp.override (
+  {
+    rocmSupport = true;
+  }
+  // removeAttrs args [ "adaptivecpp" ]
+)
diff --git a/pkgs/by-name/ad/adwaita-qt6/package.nix b/pkgs/by-name/ad/adwaita-qt6/package.nix
new file mode 100644
index 000000000000..6f00fa06544c
--- /dev/null
+++ b/pkgs/by-name/ad/adwaita-qt6/package.nix
@@ -0,0 +1,11 @@
+{
+  adwaita-qt,
+  ...
+}@args:
+
+adwaita-qt.override (
+  {
+    useQt6 = true;
+  }
+  // removeAttrs args [ "adwaita-qt" ]
+)
diff --git a/pkgs/by-name/al/alice-tools-qt5/package.nix b/pkgs/by-name/al/alice-tools-qt5/package.nix
new file mode 100644
index 000000000000..31a0462cd651
--- /dev/null
+++ b/pkgs/by-name/al/alice-tools-qt5/package.nix
@@ -0,0 +1,11 @@
+{
+  alice-tools,
+  ...
+}@args:
+
+alice-tools.override (
+  {
+    withQt5 = true;
+  }
+  // removeAttrs args [ "alice-tools" ]
+)
diff --git a/pkgs/by-name/al/alice-tools-qt6/package.nix b/pkgs/by-name/al/alice-tools-qt6/package.nix
new file mode 100644
index 000000000000..a9338be859ff
--- /dev/null
+++ b/pkgs/by-name/al/alice-tools-qt6/package.nix
@@ -0,0 +1,11 @@
+{
+  alice-tools,
+  ...
+}@args:
+
+alice-tools.override (
+  {
+    withQt6 = true;
+  }
+  // removeAttrs args [ "alice-tools" ]
+)
diff --git a/pkgs/by-name/ap/appimageupdate-qt/package.nix b/pkgs/by-name/ap/appimageupdate-qt/package.nix
new file mode 100644
index 000000000000..aac2b7886897
--- /dev/null
+++ b/pkgs/by-name/ap/appimageupdate-qt/package.nix
@@ -0,0 +1,11 @@
+{
+  appimageupdate,
+  ...
+}@args:
+
+appimageupdate.override (
+  {
+    withQtUI = true;
+  }
+  // removeAttrs args [ "appimageupdate" ]
+)
diff --git a/pkgs/by-name/ar/arduino/package.nix b/pkgs/by-name/ar/arduino/package.nix
new file mode 100644
index 000000000000..88aec9ad05cc
--- /dev/null
+++ b/pkgs/by-name/ar/arduino/package.nix
@@ -0,0 +1,11 @@
+{
+  arduino-core,
+  ...
+}@args:
+
+arduino-core.override (
+  {
+    withGui = true;
+  }
+  // removeAttrs args [ "arduino-core" ]
+)
diff --git a/pkgs/by-name/ar/arpack-mpi/package.nix b/pkgs/by-name/ar/arpack-mpi/package.nix
new file mode 100644
index 000000000000..d810c407c811
--- /dev/null
+++ b/pkgs/by-name/ar/arpack-mpi/package.nix
@@ -0,0 +1,11 @@
+{
+  arpack,
+  ...
+}@args:
+
+arpack.override (
+  {
+    useMpi = true;
+  }
+  // removeAttrs args [ "arpack" ]
+)
diff --git a/pkgs/by-name/au/audacious/package.nix b/pkgs/by-name/au/audacious/package.nix
new file mode 100644
index 000000000000..2fd0232e5d4d
--- /dev/null
+++ b/pkgs/by-name/au/audacious/package.nix
@@ -0,0 +1,11 @@
+{
+  audacious-bare,
+  ...
+}@args:
+
+audacious-bare.override (
+  {
+    withPlugins = true;
+  }
+  // removeAttrs args [ "audacious-bare" ]
+)
diff --git a/pkgs/by-name/ba/bambootracker-qt6/package.nix b/pkgs/by-name/ba/bambootracker-qt6/package.nix
new file mode 100644
index 000000000000..ab3351b33c7e
--- /dev/null
+++ b/pkgs/by-name/ba/bambootracker-qt6/package.nix
@@ -0,0 +1,11 @@
+{
+  bambootracker,
+  ...
+}@args:
+
+bambootracker.override (
+  {
+    withQt6 = true;
+  }
+  // removeAttrs args [ "bambootracker" ]
+)
diff --git a/pkgs/by-name/bl/blas-ilp64/package.nix b/pkgs/by-name/bl/blas-ilp64/package.nix
new file mode 100644
index 000000000000..52ccbbfdb271
--- /dev/null
+++ b/pkgs/by-name/bl/blas-ilp64/package.nix
@@ -0,0 +1,11 @@
+{
+  blas,
+  ...
+}@args:
+
+blas.override (
+  {
+    isILP64 = true;
+  }
+  // removeAttrs args [ "blas" ]
+)
diff --git a/pkgs/by-name/bo/bogofilter-db/package.nix b/pkgs/by-name/bo/bogofilter-db/package.nix
new file mode 100644
index 000000000000..de37cc3456ca
--- /dev/null
+++ b/pkgs/by-name/bo/bogofilter-db/package.nix
@@ -0,0 +1,15 @@
+{
+  bogofilter,
+  db,
+  ...
+}@args:
+
+bogofilter.override (
+  {
+    database = db;
+  }
+  // removeAttrs args [
+    "bogofilter"
+    "db"
+  ]
+)
diff --git a/pkgs/by-name/bo/bogofilter-sqlite/package.nix b/pkgs/by-name/bo/bogofilter-sqlite/package.nix
new file mode 100644
index 000000000000..b1ff6e7c3681
--- /dev/null
+++ b/pkgs/by-name/bo/bogofilter-sqlite/package.nix
@@ -0,0 +1,15 @@
+{
+  bogofilter,
+  sqlite,
+  ...
+}@args:
+
+bogofilter.override (
+  {
+    database = sqlite;
+  }
+  // removeAttrs args [
+    "bogofilter"
+    "sqlite"
+  ]
+)
diff --git a/pkgs/by-name/bo/boinc-headless/package.nix b/pkgs/by-name/bo/boinc-headless/package.nix
new file mode 100644
index 000000000000..0227c65e4ca7
--- /dev/null
+++ b/pkgs/by-name/bo/boinc-headless/package.nix
@@ -0,0 +1,11 @@
+{
+  boinc,
+  ...
+}@args:
+
+boinc.override (
+  {
+    headless = true;
+  }
+  // removeAttrs args [ "boinc" ]
+)
diff --git a/pkgs/by-name/bo/botanEsdm/package.nix b/pkgs/by-name/bo/botanEsdm/package.nix
new file mode 100644
index 000000000000..1054cb85d35e
--- /dev/null
+++ b/pkgs/by-name/bo/botanEsdm/package.nix
@@ -0,0 +1,11 @@
+{
+  botan3,
+  ...
+}@args:
+
+botan3.override (
+  {
+    withEsdm = true;
+  }
+  // removeAttrs args [ "botan3" ]
+)
diff --git a/pkgs/by-name/bo/bozohttpd-minimal/package.nix b/pkgs/by-name/bo/bozohttpd-minimal/package.nix
new file mode 100644
index 000000000000..b24f1638254c
--- /dev/null
+++ b/pkgs/by-name/bo/bozohttpd-minimal/package.nix
@@ -0,0 +1,11 @@
+{
+  bozohttpd,
+  ...
+}@args:
+
+bozohttpd.override (
+  {
+    minimal = true;
+  }
+  // removeAttrs args [ "bozohttpd" ]
+)
diff --git a/pkgs/by-name/bt/btop-cuda/package.nix b/pkgs/by-name/bt/btop-cuda/package.nix
new file mode 100644
index 000000000000..06af01831e6f
--- /dev/null
+++ b/pkgs/by-name/bt/btop-cuda/package.nix
@@ -0,0 +1,11 @@
+{
+  btop,
+  ...
+}@args:
+
+btop.override (
+  {
+    cudaSupport = true;
+  }
+  // removeAttrs args [ "btop" ]
+)
diff --git a/pkgs/by-name/bt/btop-rocm/package.nix b/pkgs/by-name/bt/btop-rocm/package.nix
new file mode 100644
index 000000000000..7d77f9069b68
--- /dev/null
+++ b/pkgs/by-name/bt/btop-rocm/package.nix
@@ -0,0 +1,11 @@
+{
+  btop,
+  ...
+}@args:
+
+btop.override (
+  {
+    rocmSupport = true;
+  }
+  // removeAttrs args [ "btop" ]
+)
diff --git a/pkgs/by-name/ca/cameractrls-gtk3/package.nix b/pkgs/by-name/ca/cameractrls-gtk3/package.nix
new file mode 100644
index 000000000000..e5a9cd86d56b
--- /dev/null
+++ b/pkgs/by-name/ca/cameractrls-gtk3/package.nix
@@ -0,0 +1,11 @@
+{
+  cameractrls,
+  ...
+}@args:
+
+cameractrls.override (
+  {
+    withGtk = 3;
+  }
+  // removeAttrs args [ "cameractrls" ]
+)
diff --git a/pkgs/by-name/ca/cameractrls-gtk4/package.nix b/pkgs/by-name/ca/cameractrls-gtk4/package.nix
new file mode 100644
index 000000000000..0f465b8b158b
--- /dev/null
+++ b/pkgs/by-name/ca/cameractrls-gtk4/package.nix
@@ -0,0 +1,11 @@
+{
+  cameractrls,
+  ...
+}@args:
+
+cameractrls.override (
+  {
+    withGtk = 4;
+  }
+  // removeAttrs args [ "cameractrls" ]
+)
diff --git a/pkgs/by-name/co/codeblocksFull/package.nix b/pkgs/by-name/co/codeblocksFull/package.nix
new file mode 100644
index 000000000000..2db9fb94a94f
--- /dev/null
+++ b/pkgs/by-name/co/codeblocksFull/package.nix
@@ -0,0 +1,11 @@
+{
+  codeblocks,
+  ...
+}@args:
+
+codeblocks.override (
+  {
+    contribPlugins = true;
+  }
+  // removeAttrs args [ "codeblocks" ]
+)
diff --git a/pkgs/by-name/co/colmapWithCuda/package.nix b/pkgs/by-name/co/colmapWithCuda/package.nix
new file mode 100644
index 000000000000..6e6435523f49
--- /dev/null
+++ b/pkgs/by-name/co/colmapWithCuda/package.nix
@@ -0,0 +1,11 @@
+{
+  colmap,
+  ...
+}@args:
+
+colmap.override (
+  {
+    cudaSupport = true;
+  }
+  // removeAttrs args [ "colmap" ]
+)
diff --git a/pkgs/by-name/co/colord-gtk4/package.nix b/pkgs/by-name/co/colord-gtk4/package.nix
new file mode 100644
index 000000000000..5206ff914340
--- /dev/null
+++ b/pkgs/by-name/co/colord-gtk4/package.nix
@@ -0,0 +1,11 @@
+{
+  colord-gtk,
+  ...
+}@args:
+
+colord-gtk.override (
+  {
+    withGtk4 = true;
+  }
+  // removeAttrs args [ "colord-gtk" ]
+)
diff --git a/pkgs/by-name/da/davix-copy/package.nix b/pkgs/by-name/da/davix-copy/package.nix
new file mode 100644
index 000000000000..67fc70cccdcf
--- /dev/null
+++ b/pkgs/by-name/da/davix-copy/package.nix
@@ -0,0 +1,11 @@
+{
+  davix,
+  ...
+}@args:
+
+davix.override (
+  {
+    enableThirdPartyCopy = true;
+  }
+  // removeAttrs args [ "davix" ]
+)
diff --git a/pkgs/by-name/db/dblatexFull/package.nix b/pkgs/by-name/db/dblatexFull/package.nix
new file mode 100644
index 000000000000..3c60fe196e41
--- /dev/null
+++ b/pkgs/by-name/db/dblatexFull/package.nix
@@ -0,0 +1,11 @@
+{
+  dblatex,
+  ...
+}@args:
+
+dblatex.override (
+  {
+    enableAllFeatures = true;
+  }
+  // removeAttrs args [ "dblatex" ]
+)
diff --git a/pkgs/by-name/dd/ddnet-server/package.nix b/pkgs/by-name/dd/ddnet-server/package.nix
new file mode 100644
index 000000000000..9fa01bedc0b9
--- /dev/null
+++ b/pkgs/by-name/dd/ddnet-server/package.nix
@@ -0,0 +1,11 @@
+{
+  ddnet,
+  ...
+}@args:
+
+ddnet.override (
+  {
+    buildClient = false;
+  }
+  // removeAttrs args [ "ddnet" ]
+)
diff --git a/pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix b/pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix
new file mode 100644
index 000000000000..8c3ccf5fb5a8
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix
@@ -0,0 +1,11 @@
+{
+  dmenu-rs,
+  ...
+}@args:
+
+dmenu-rs.override (
+  {
+    enablePlugins = true;
+  }
+  // removeAttrs args [ "dmenu-rs" ]
+)
diff --git a/pkgs/by-name/do/docker-client/package.nix b/pkgs/by-name/do/docker-client/package.nix
new file mode 100644
index 000000000000..c272f8faf8a0
--- /dev/null
+++ b/pkgs/by-name/do/docker-client/package.nix
@@ -0,0 +1,11 @@
+{
+  docker,
+  ...
+}@args:
+
+docker.override (
+  {
+    clientOnly = true;
+  }
+  // removeAttrs args [ "docker" ]
+)
diff --git a/pkgs/by-name/ep/eprover-ho/package.nix b/pkgs/by-name/ep/eprover-ho/package.nix
new file mode 100644
index 000000000000..fb5c32d8067d
--- /dev/null
+++ b/pkgs/by-name/ep/eprover-ho/package.nix
@@ -0,0 +1,11 @@
+{
+  eprover,
+  ...
+}@args:
+
+eprover.override (
+  {
+    enableHO = true;
+  }
+  // removeAttrs args [ "eprover" ]
+)
diff --git a/pkgs/by-name/fa/factorio-demo/package.nix b/pkgs/by-name/fa/factorio-demo/package.nix
new file mode 100644
index 000000000000..ce4e832d8853
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-demo/package.nix
@@ -0,0 +1,11 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "demo";
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-headless/package.nix b/pkgs/by-name/fa/factorio-headless/package.nix
new file mode 100644
index 000000000000..8f9d0296c0f9
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-headless/package.nix
@@ -0,0 +1,11 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "headless";
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fa/factorio-space-age/package.nix b/pkgs/by-name/fa/factorio-space-age/package.nix
new file mode 100644
index 000000000000..909a4eba5af7
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-space-age/package.nix
@@ -0,0 +1,11 @@
+{
+  factorio,
+  ...
+}@args:
+
+factorio.override (
+  {
+    releaseType = "expansion";
+  }
+  // removeAttrs args [ "factorio" ]
+)
diff --git a/pkgs/by-name/fc/fceux-qt5/package.nix b/pkgs/by-name/fc/fceux-qt5/package.nix
new file mode 100644
index 000000000000..09ce6d36c674
--- /dev/null
+++ b/pkgs/by-name/fc/fceux-qt5/package.nix
@@ -0,0 +1,11 @@
+{
+  fceux,
+  ...
+}@args:
+
+fceux.override (
+  {
+    ___qtVersion = "5";
+  }
+  // removeAttrs args [ "fceux" ]
+)
diff --git a/pkgs/by-name/fc/fceux-qt6/package.nix b/pkgs/by-name/fc/fceux-qt6/package.nix
new file mode 100644
index 000000000000..f0ec9c67c5ae
--- /dev/null
+++ b/pkgs/by-name/fc/fceux-qt6/package.nix
@@ -0,0 +1,11 @@
+{
+  fceux,
+  ...
+}@args:
+
+fceux.override (
+  {
+    ___qtVersion = "6";
+  }
+  // removeAttrs args [ "fceux" ]
+)
diff --git a/pkgs/by-name/ff/fftwLongDouble/package.nix b/pkgs/by-name/ff/fftwLongDouble/package.nix
new file mode 100644
index 000000000000..41879abe00f9
--- /dev/null
+++ b/pkgs/by-name/ff/fftwLongDouble/package.nix
@@ -0,0 +1,11 @@
+{
+  fftw,
+  ...
+}@args:
+
+fftw.override (
+  {
+    precision = "long-double";
+  }
+  // removeAttrs args [ "fftw" ]
+)
diff --git a/pkgs/by-name/ff/fftwMpi/package.nix b/pkgs/by-name/ff/fftwMpi/package.nix
new file mode 100644
index 000000000000..ae3a6276ef56
--- /dev/null
+++ b/pkgs/by-name/ff/fftwMpi/package.nix
@@ -0,0 +1,11 @@
+{
+  fftw,
+  ...
+}@args:
+
+fftw.override (
+  {
+    enableMpi = true;
+  }
+  // removeAttrs args [ "fftw" ]
+)
diff --git a/pkgs/by-name/ff/fftwSinglePrec/package.nix b/pkgs/by-name/ff/fftwSinglePrec/package.nix
new file mode 100644
index 000000000000..2774e7222343
--- /dev/null
+++ b/pkgs/by-name/ff/fftwSinglePrec/package.nix
@@ -0,0 +1,11 @@
+{
+  fftw,
+  ...
+}@args:
+
+fftw.override (
+  {
+    precision = "single";
+  }
+  // removeAttrs args [ "fftw" ]
+)
diff --git a/pkgs/by-name/fi/firewalld-gui/package.nix b/pkgs/by-name/fi/firewalld-gui/package.nix
new file mode 100644
index 000000000000..1c54a69ffacb
--- /dev/null
+++ b/pkgs/by-name/fi/firewalld-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  firewalld,
+  ...
+}@args:
+
+firewalld.override (
+  {
+    withGui = true;
+  }
+  // removeAttrs args [ "firewalld" ]
+)
diff --git a/pkgs/by-name/fl/fluffychat-web/package.nix b/pkgs/by-name/fl/fluffychat-web/package.nix
new file mode 100644
index 000000000000..daf5c20dcc1d
--- /dev/null
+++ b/pkgs/by-name/fl/fluffychat-web/package.nix
@@ -0,0 +1,11 @@
+{
+  fluffychat,
+  ...
+}@args:
+
+fluffychat.override (
+  {
+    targetFlutterPlatform = "web";
+  }
+  // removeAttrs args [ "fluffychat" ]
+)
diff --git a/pkgs/by-name/ga/gawkInteractive/package.nix b/pkgs/by-name/ga/gawkInteractive/package.nix
new file mode 100644
index 000000000000..9b5f8ea04ad5
--- /dev/null
+++ b/pkgs/by-name/ga/gawkInteractive/package.nix
@@ -0,0 +1,11 @@
+{
+  gawk,
+  ...
+}@args:
+
+gawk.override (
+  {
+    interactive = true;
+  }
+  // removeAttrs args [ "gawk" ]
+)
diff --git a/pkgs/by-name/gd/gdbHostCpuOnly/package.nix b/pkgs/by-name/gd/gdbHostCpuOnly/package.nix
new file mode 100644
index 000000000000..617b19d64fc4
--- /dev/null
+++ b/pkgs/by-name/gd/gdbHostCpuOnly/package.nix
@@ -0,0 +1,11 @@
+{
+  gdb,
+  ...
+}@args:
+
+gdb.override (
+  {
+    hostCpuOnly = true;
+  }
+  // removeAttrs args [ "gdb" ]
+)
diff --git a/pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix b/pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix
new file mode 100644
index 000000000000..199d018fb553
--- /dev/null
+++ b/pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix
@@ -0,0 +1,11 @@
+{
+  geoclue2,
+  ...
+}@args:
+
+geoclue2.override (
+  {
+    withDemoAgent = true;
+  }
+  // removeAttrs args [ "geoclue2" ]
+)
diff --git a/pkgs/by-name/gh/ghdl-gcc/package.nix b/pkgs/by-name/gh/ghdl-gcc/package.nix
new file mode 100644
index 000000000000..9d1caac7908f
--- /dev/null
+++ b/pkgs/by-name/gh/ghdl-gcc/package.nix
@@ -0,0 +1,11 @@
+{
+  ghdl,
+  ...
+}@args:
+
+ghdl.override (
+  {
+    backend = "gcc";
+  }
+  // removeAttrs args [ "ghdl" ]
+)
diff --git a/pkgs/by-name/gh/ghdl-llvm/package.nix b/pkgs/by-name/gh/ghdl-llvm/package.nix
new file mode 100644
index 000000000000..d3d08a9d9336
--- /dev/null
+++ b/pkgs/by-name/gh/ghdl-llvm/package.nix
@@ -0,0 +1,11 @@
+{
+  ghdl,
+  ...
+}@args:
+
+ghdl.override (
+  {
+    backend = "llvm";
+  }
+  // removeAttrs args [ "ghdl" ]
+)
diff --git a/pkgs/by-name/gh/ghdl-mcode/package.nix b/pkgs/by-name/gh/ghdl-mcode/package.nix
new file mode 100644
index 000000000000..96023b038564
--- /dev/null
+++ b/pkgs/by-name/gh/ghdl-mcode/package.nix
@@ -0,0 +1,11 @@
+{
+  ghdl,
+  ...
+}@args:
+
+ghdl.override (
+  {
+    backend = "mcode";
+  }
+  // removeAttrs args [ "ghdl" ]
+)
diff --git a/pkgs/by-name/gi/giac-with-xcas/package.nix b/pkgs/by-name/gi/giac-with-xcas/package.nix
new file mode 100644
index 000000000000..092ec8bac6a6
--- /dev/null
+++ b/pkgs/by-name/gi/giac-with-xcas/package.nix
@@ -0,0 +1,11 @@
+{
+  giac,
+  ...
+}@args:
+
+giac.override (
+  {
+    enableGUI = true;
+  }
+  // removeAttrs args [ "giac" ]
+)
diff --git a/pkgs/by-name/gm/gmpxx/package.nix b/pkgs/by-name/gm/gmpxx/package.nix
new file mode 100644
index 000000000000..c79b96976d9c
--- /dev/null
+++ b/pkgs/by-name/gm/gmpxx/package.nix
@@ -0,0 +1,11 @@
+{
+  gmp,
+  ...
+}@args:
+
+gmp.override (
+  {
+    cxx = true;
+  }
+  // removeAttrs args [ "gmp" ]
+)
diff --git a/pkgs/by-name/go/go2tv-lite/package.nix b/pkgs/by-name/go/go2tv-lite/package.nix
new file mode 100644
index 000000000000..43d86b4f269d
--- /dev/null
+++ b/pkgs/by-name/go/go2tv-lite/package.nix
@@ -0,0 +1,11 @@
+{
+  go2tv,
+  ...
+}@args:
+
+go2tv.override (
+  {
+    withGui = false;
+  }
+  // removeAttrs args [ "go2tv" ]
+)
diff --git a/pkgs/by-name/gp/gparted-full/package.nix b/pkgs/by-name/gp/gparted-full/package.nix
new file mode 100644
index 000000000000..e85db779cee9
--- /dev/null
+++ b/pkgs/by-name/gp/gparted-full/package.nix
@@ -0,0 +1,11 @@
+{
+  gparted,
+  ...
+}@args:
+
+gparted.override (
+  {
+    withAllTools = true;
+  }
+  // removeAttrs args [ "gparted" ]
+)
diff --git a/pkgs/by-name/gp/gpm-ncurses/package.nix b/pkgs/by-name/gp/gpm-ncurses/package.nix
new file mode 100644
index 000000000000..cdc56ecb6de5
--- /dev/null
+++ b/pkgs/by-name/gp/gpm-ncurses/package.nix
@@ -0,0 +1,11 @@
+{
+  gpm,
+  ...
+}@args:
+
+gpm.override (
+  {
+    withNcurses = true;
+  }
+  // removeAttrs args [ "gpm" ]
+)
diff --git a/pkgs/by-name/gr/graphicsmagick_q16/package.nix b/pkgs/by-name/gr/graphicsmagick_q16/package.nix
new file mode 100644
index 000000000000..730b7c103a72
--- /dev/null
+++ b/pkgs/by-name/gr/graphicsmagick_q16/package.nix
@@ -0,0 +1,11 @@
+{
+  graphicsmagick,
+  ...
+}@args:
+
+graphicsmagick.override (
+  {
+    quantumdepth = 16;
+  }
+  // removeAttrs args [ "graphicsmagick" ]
+)
diff --git a/pkgs/by-name/gr/gridcoin-researchd/package.nix b/pkgs/by-name/gr/gridcoin-researchd/package.nix
new file mode 100644
index 000000000000..9b7b2c460881
--- /dev/null
+++ b/pkgs/by-name/gr/gridcoin-researchd/package.nix
@@ -0,0 +1,11 @@
+{
+  gridcoin-research,
+  ...
+}@args:
+
+gridcoin-research.override (
+  {
+    withGui = false;
+  }
+  // removeAttrs args [ "gridcoin-research" ]
+)
diff --git a/pkgs/by-name/gr/gruppled-white-cursors/package.nix b/pkgs/by-name/gr/gruppled-white-cursors/package.nix
new file mode 100644
index 000000000000..55a8310cebc5
--- /dev/null
+++ b/pkgs/by-name/gr/gruppled-white-cursors/package.nix
@@ -0,0 +1,11 @@
+{
+  gruppled-black-cursors,
+  ...
+}@args:
+
+gruppled-black-cursors.override (
+  {
+    theme = "white";
+  }
+  // removeAttrs args [ "gruppled-black-cursors" ]
+)
diff --git a/pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix b/pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix
new file mode 100644
index 000000000000..56b7a5a3147a
--- /dev/null
+++ b/pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix
@@ -0,0 +1,11 @@
+{
+  gruppled-black-lite-cursors,
+  ...
+}@args:
+
+gruppled-black-lite-cursors.override (
+  {
+    theme = "white";
+  }
+  // removeAttrs args [ "gruppled-black-lite-cursors" ]
+)
diff --git a/pkgs/by-name/hi/highfive-mpi/package.nix b/pkgs/by-name/hi/highfive-mpi/package.nix
new file mode 100644
index 000000000000..1a758b324c14
--- /dev/null
+++ b/pkgs/by-name/hi/highfive-mpi/package.nix
@@ -0,0 +1,15 @@
+{
+  highfive,
+  hdf5-mpi,
+  ...
+}@args:
+
+highfive.override (
+  {
+    hdf5 = hdf5-mpi;
+  }
+  // removeAttrs args [
+    "highfive"
+    "hdf5-mpi"
+  ]
+)
diff --git a/pkgs/by-name/hp/hplipWithPlugin/package.nix b/pkgs/by-name/hp/hplipWithPlugin/package.nix
new file mode 100644
index 000000000000..dac15587cb90
--- /dev/null
+++ b/pkgs/by-name/hp/hplipWithPlugin/package.nix
@@ -0,0 +1,11 @@
+{
+  hplip,
+  ...
+}@args:
+
+hplip.override (
+  {
+    withPlugin = true;
+  }
+  // removeAttrs args [ "hplip" ]
+)
diff --git a/pkgs/by-name/ht/htop-vim/package.nix b/pkgs/by-name/ht/htop-vim/package.nix
new file mode 100644
index 000000000000..b1b11ac39f29
--- /dev/null
+++ b/pkgs/by-name/ht/htop-vim/package.nix
@@ -0,0 +1,11 @@
+{
+  htop,
+  ...
+}@args:
+
+htop.override (
+  {
+    withVimKeys = true;
+  }
+  // removeAttrs args [ "htop" ]
+)
diff --git a/pkgs/by-name/in/inspircdMinimal/package.nix b/pkgs/by-name/in/inspircdMinimal/package.nix
new file mode 100644
index 000000000000..95ec2e2ae465
--- /dev/null
+++ b/pkgs/by-name/in/inspircdMinimal/package.nix
@@ -0,0 +1,11 @@
+{
+  inspircd,
+  ...
+}@args:
+
+inspircd.override (
+  {
+    extraModules = [ ];
+  }
+  // removeAttrs args [ "inspircd" ]
+)
diff --git a/pkgs/by-name/ja/jackmix_jack1/package.nix b/pkgs/by-name/ja/jackmix_jack1/package.nix
new file mode 100644
index 000000000000..13d87151d371
--- /dev/null
+++ b/pkgs/by-name/ja/jackmix_jack1/package.nix
@@ -0,0 +1,15 @@
+{
+  jackmix,
+  jack1,
+  ...
+}@args:
+
+jackmix.override (
+  {
+    jack = jack1;
+  }
+  // removeAttrs args [
+    "jackmix"
+    "jack1"
+  ]
+)
diff --git a/pkgs/by-name/js/jsoncppSecureMemory/package.nix b/pkgs/by-name/js/jsoncppSecureMemory/package.nix
new file mode 100644
index 000000000000..6b509d6d199b
--- /dev/null
+++ b/pkgs/by-name/js/jsoncppSecureMemory/package.nix
@@ -0,0 +1,11 @@
+{
+  jsoncpp,
+  ...
+}@args:
+
+jsoncpp.override (
+  {
+    secureMemory = true;
+  }
+  // removeAttrs args [ "jsoncpp" ]
+)
diff --git a/pkgs/by-name/ka/kanata-with-cmd/package.nix b/pkgs/by-name/ka/kanata-with-cmd/package.nix
new file mode 100644
index 000000000000..f6b7937993a5
--- /dev/null
+++ b/pkgs/by-name/ka/kanata-with-cmd/package.nix
@@ -0,0 +1,11 @@
+{
+  kanata,
+  ...
+}@args:
+
+kanata.override (
+  {
+    withCmd = true;
+  }
+  // removeAttrs args [ "kanata" ]
+)
diff --git a/pkgs/by-name/la/lagrange-tui/package.nix b/pkgs/by-name/la/lagrange-tui/package.nix
new file mode 100644
index 000000000000..f7a56dada1ad
--- /dev/null
+++ b/pkgs/by-name/la/lagrange-tui/package.nix
@@ -0,0 +1,11 @@
+{
+  lagrange,
+  ...
+}@args:
+
+lagrange.override (
+  {
+    enableTUI = true;
+  }
+  // removeAttrs args [ "lagrange" ]
+)
diff --git a/pkgs/by-name/la/lapack-ilp64/package.nix b/pkgs/by-name/la/lapack-ilp64/package.nix
new file mode 100644
index 000000000000..e6da9c8d3dfb
--- /dev/null
+++ b/pkgs/by-name/la/lapack-ilp64/package.nix
@@ -0,0 +1,11 @@
+{
+  lapack,
+  ...
+}@args:
+
+lapack.override (
+  {
+    isILP64 = true;
+  }
+  // removeAttrs args [ "lapack" ]
+)
diff --git a/pkgs/by-name/li/libastyle/package.nix b/pkgs/by-name/li/libastyle/package.nix
new file mode 100644
index 000000000000..ad781ee8eeaa
--- /dev/null
+++ b/pkgs/by-name/li/libastyle/package.nix
@@ -0,0 +1,11 @@
+{
+  astyle,
+  ...
+}@args:
+
+astyle.override (
+  {
+    asLibrary = true;
+  }
+  // removeAttrs args [ "astyle" ]
+)
diff --git a/pkgs/by-name/li/libdbusmenu-gtk3/package.nix b/pkgs/by-name/li/libdbusmenu-gtk3/package.nix
new file mode 100644
index 000000000000..eb49759af4d3
--- /dev/null
+++ b/pkgs/by-name/li/libdbusmenu-gtk3/package.nix
@@ -0,0 +1,11 @@
+{
+  libdbusmenu,
+  ...
+}@args:
+
+libdbusmenu.override (
+  {
+    withGtk3 = true;
+  }
+  // removeAttrs args [ "libdbusmenu" ]
+)
diff --git a/pkgs/by-name/li/libjack2/package.nix b/pkgs/by-name/li/libjack2/package.nix
new file mode 100644
index 000000000000..58c4647eb73e
--- /dev/null
+++ b/pkgs/by-name/li/libjack2/package.nix
@@ -0,0 +1,11 @@
+{
+  jack2,
+  ...
+}@args:
+
+jack2.override (
+  {
+    prefix = "lib";
+  }
+  // removeAttrs args [ "jack2" ]
+)
diff --git a/pkgs/by-name/li/libjpeg8/package.nix b/pkgs/by-name/li/libjpeg8/package.nix
new file mode 100644
index 000000000000..c590928c593a
--- /dev/null
+++ b/pkgs/by-name/li/libjpeg8/package.nix
@@ -0,0 +1,11 @@
+{
+  libjpeg_turbo,
+  ...
+}@args:
+
+libjpeg_turbo.override (
+  {
+    enableJpeg8 = true;
+  }
+  // removeAttrs args [ "libjpeg_turbo" ]
+)
diff --git a/pkgs/by-name/li/libkrun-sev/package.nix b/pkgs/by-name/li/libkrun-sev/package.nix
new file mode 100644
index 000000000000..9304504ed185
--- /dev/null
+++ b/pkgs/by-name/li/libkrun-sev/package.nix
@@ -0,0 +1,11 @@
+{
+  libkrun,
+  ...
+}@args:
+
+libkrun.override (
+  {
+    variant = "sev";
+  }
+  // removeAttrs args [ "libkrun" ]
+)
diff --git a/pkgs/by-name/li/libkrun-tdx/package.nix b/pkgs/by-name/li/libkrun-tdx/package.nix
new file mode 100644
index 000000000000..54a13821c1d9
--- /dev/null
+++ b/pkgs/by-name/li/libkrun-tdx/package.nix
@@ -0,0 +1,11 @@
+{
+  libkrun,
+  ...
+}@args:
+
+libkrun.override (
+  {
+    variant = "tdx";
+  }
+  // removeAttrs args [ "libkrun" ]
+)
diff --git a/pkgs/by-name/li/libnma-gtk4/package.nix b/pkgs/by-name/li/libnma-gtk4/package.nix
new file mode 100644
index 000000000000..02de09f74200
--- /dev/null
+++ b/pkgs/by-name/li/libnma-gtk4/package.nix
@@ -0,0 +1,11 @@
+{
+  libnma,
+  ...
+}@args:
+
+libnma.override (
+  {
+    withGtk4 = true;
+  }
+  // removeAttrs args [ "libnma" ]
+)
diff --git a/pkgs/by-name/li/libportal-gtk3/package.nix b/pkgs/by-name/li/libportal-gtk3/package.nix
new file mode 100644
index 000000000000..a0f462ccc871
--- /dev/null
+++ b/pkgs/by-name/li/libportal-gtk3/package.nix
@@ -0,0 +1,11 @@
+{
+  libportal,
+  ...
+}@args:
+
+libportal.override (
+  {
+    variant = "gtk3";
+  }
+  // removeAttrs args [ "libportal" ]
+)
diff --git a/pkgs/by-name/li/libportal-gtk4/package.nix b/pkgs/by-name/li/libportal-gtk4/package.nix
new file mode 100644
index 000000000000..d36072e054f5
--- /dev/null
+++ b/pkgs/by-name/li/libportal-gtk4/package.nix
@@ -0,0 +1,11 @@
+{
+  libportal,
+  ...
+}@args:
+
+libportal.override (
+  {
+    variant = "gtk4";
+  }
+  // removeAttrs args [ "libportal" ]
+)
diff --git a/pkgs/by-name/li/libportal-qt5/package.nix b/pkgs/by-name/li/libportal-qt5/package.nix
new file mode 100644
index 000000000000..eadfaac09d7e
--- /dev/null
+++ b/pkgs/by-name/li/libportal-qt5/package.nix
@@ -0,0 +1,11 @@
+{
+  libportal,
+  ...
+}@args:
+
+libportal.override (
+  {
+    variant = "qt5";
+  }
+  // removeAttrs args [ "libportal" ]
+)
diff --git a/pkgs/by-name/li/libportal-qt6/package.nix b/pkgs/by-name/li/libportal-qt6/package.nix
new file mode 100644
index 000000000000..0c0f4bfd804d
--- /dev/null
+++ b/pkgs/by-name/li/libportal-qt6/package.nix
@@ -0,0 +1,11 @@
+{
+  libportal,
+  ...
+}@args:
+
+libportal.override (
+  {
+    variant = "qt6";
+  }
+  // removeAttrs args [ "libportal" ]
+)
diff --git a/pkgs/by-name/li/libubox-nossl/package.nix b/pkgs/by-name/li/libubox-nossl/package.nix
new file mode 100644
index 000000000000..2ecc72aa025f
--- /dev/null
+++ b/pkgs/by-name/li/libubox-nossl/package.nix
@@ -0,0 +1,11 @@
+{
+  libubox,
+  ...
+}@args:
+
+libubox.override (
+  {
+    with_ustream_ssl = false;
+  }
+  // removeAttrs args [ "libubox" ]
+)
diff --git a/pkgs/by-name/li/libva/package.nix b/pkgs/by-name/li/libva/package.nix
new file mode 100644
index 000000000000..433a937e50ec
--- /dev/null
+++ b/pkgs/by-name/li/libva/package.nix
@@ -0,0 +1,11 @@
+{
+  libva-minimal,
+  ...
+}@args:
+
+libva-minimal.override (
+  {
+    minimal = false;
+  }
+  // removeAttrs args [ "libva-minimal" ]
+)
diff --git a/pkgs/by-name/li/libxcrypt-legacy/package.nix b/pkgs/by-name/li/libxcrypt-legacy/package.nix
new file mode 100644
index 000000000000..cc2bd48a6160
--- /dev/null
+++ b/pkgs/by-name/li/libxcrypt-legacy/package.nix
@@ -0,0 +1,11 @@
+{
+  libxcrypt,
+  ...
+}@args:
+
+libxcrypt.override (
+  {
+    enableHashes = "all";
+  }
+  // removeAttrs args [ "libxcrypt" ]
+)
diff --git a/pkgs/by-name/li/libzint/package.nix b/pkgs/by-name/li/libzint/package.nix
new file mode 100644
index 000000000000..bd1c63083c9d
--- /dev/null
+++ b/pkgs/by-name/li/libzint/package.nix
@@ -0,0 +1,11 @@
+{
+  zint-qt,
+  ...
+}@args:
+
+zint-qt.override (
+  {
+    withGUI = false;
+  }
+  // removeAttrs args [ "zint-qt" ]
+)
diff --git a/pkgs/by-name/li/lightdm_qt/package.nix b/pkgs/by-name/li/lightdm_qt/package.nix
new file mode 100644
index 000000000000..44e8ab232638
--- /dev/null
+++ b/pkgs/by-name/li/lightdm_qt/package.nix
@@ -0,0 +1,11 @@
+{
+  lightdm,
+  ...
+}@args:
+
+lightdm.override (
+  {
+    withQt5 = true;
+  }
+  // removeAttrs args [ "lightdm" ]
+)
diff --git a/pkgs/by-name/li/limine-full/package.nix b/pkgs/by-name/li/limine-full/package.nix
new file mode 100644
index 000000000000..4ec6cc1e5e97
--- /dev/null
+++ b/pkgs/by-name/li/limine-full/package.nix
@@ -0,0 +1,11 @@
+{
+  limine,
+  ...
+}@args:
+
+limine.override (
+  {
+    enableAll = true;
+  }
+  // removeAttrs args [ "limine" ]
+)
diff --git a/pkgs/by-name/li/linux-router-without-wifi/package.nix b/pkgs/by-name/li/linux-router-without-wifi/package.nix
new file mode 100644
index 000000000000..6788121a9793
--- /dev/null
+++ b/pkgs/by-name/li/linux-router-without-wifi/package.nix
@@ -0,0 +1,11 @@
+{
+  linux-router,
+  ...
+}@args:
+
+linux-router.override (
+  {
+    useWifiDependencies = false;
+  }
+  // removeAttrs args [ "linux-router" ]
+)
diff --git a/pkgs/by-name/lk/lklWithFirewall/package.nix b/pkgs/by-name/lk/lklWithFirewall/package.nix
new file mode 100644
index 000000000000..8ca881e8b339
--- /dev/null
+++ b/pkgs/by-name/lk/lklWithFirewall/package.nix
@@ -0,0 +1,11 @@
+{
+  lkl,
+  ...
+}@args:
+
+lkl.override (
+  {
+    firewallSupport = true;
+  }
+  // removeAttrs args [ "lkl" ]
+)
diff --git a/pkgs/by-name/ls/lshw-gui/package.nix b/pkgs/by-name/ls/lshw-gui/package.nix
new file mode 100644
index 000000000000..81ab2182bf75
--- /dev/null
+++ b/pkgs/by-name/ls/lshw-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  lshw,
+  ...
+}@args:
+
+lshw.override (
+  {
+    withGUI = true;
+  }
+  // removeAttrs args [ "lshw" ]
+)
diff --git a/pkgs/by-name/lu/luabind_luajit/package.nix b/pkgs/by-name/lu/luabind_luajit/package.nix
new file mode 100644
index 000000000000..f76b766675d2
--- /dev/null
+++ b/pkgs/by-name/lu/luabind_luajit/package.nix
@@ -0,0 +1,15 @@
+{
+  luabind,
+  luajit,
+  ...
+}@args:
+
+luabind.override (
+  {
+    lua = luajit;
+  }
+  // removeAttrs args [
+    "luabind"
+    "luajit"
+  ]
+)
diff --git a/pkgs/by-name/lu/luanti-client/package.nix b/pkgs/by-name/lu/luanti-client/package.nix
new file mode 100644
index 000000000000..31d3ac9d699a
--- /dev/null
+++ b/pkgs/by-name/lu/luanti-client/package.nix
@@ -0,0 +1,11 @@
+{
+  luanti,
+  ...
+}@args:
+
+luanti.override (
+  {
+    buildServer = false;
+  }
+  // removeAttrs args [ "luanti" ]
+)
diff --git a/pkgs/by-name/lu/luanti-server/package.nix b/pkgs/by-name/lu/luanti-server/package.nix
new file mode 100644
index 000000000000..9f4a89b980d9
--- /dev/null
+++ b/pkgs/by-name/lu/luanti-server/package.nix
@@ -0,0 +1,11 @@
+{
+  luanti,
+  ...
+}@args:
+
+luanti.override (
+  {
+    buildClient = false;
+  }
+  // removeAttrs args [ "luanti" ]
+)
diff --git a/pkgs/by-name/ma/mariadb-embedded/package.nix b/pkgs/by-name/ma/mariadb-embedded/package.nix
new file mode 100644
index 000000000000..93a79a1b33f3
--- /dev/null
+++ b/pkgs/by-name/ma/mariadb-embedded/package.nix
@@ -0,0 +1,11 @@
+{
+  mariadb,
+  ...
+}@args:
+
+mariadb.override (
+  {
+    withEmbedded = true;
+  }
+  // removeAttrs args [ "mariadb" ]
+)
diff --git a/pkgs/by-name/me/mercurialFull/package.nix b/pkgs/by-name/me/mercurialFull/package.nix
new file mode 100644
index 000000000000..475eb7addbb0
--- /dev/null
+++ b/pkgs/by-name/me/mercurialFull/package.nix
@@ -0,0 +1,11 @@
+{
+  mercurial,
+  ...
+}@args:
+
+mercurial.override (
+  {
+    fullBuild = true;
+  }
+  // removeAttrs args [ "mercurial" ]
+)
diff --git a/pkgs/by-name/mi/miniupnpd-nftables/package.nix b/pkgs/by-name/mi/miniupnpd-nftables/package.nix
new file mode 100644
index 000000000000..6bda5a619bb0
--- /dev/null
+++ b/pkgs/by-name/mi/miniupnpd-nftables/package.nix
@@ -0,0 +1,11 @@
+{
+  miniupnpd,
+  ...
+}@args:
+
+miniupnpd.override (
+  {
+    firewall = "nftables";
+  }
+  // removeAttrs args [ "miniupnpd" ]
+)
diff --git a/pkgs/by-name/mk/mkosi-full/package.nix b/pkgs/by-name/mk/mkosi-full/package.nix
new file mode 100644
index 000000000000..16d240493e08
--- /dev/null
+++ b/pkgs/by-name/mk/mkosi-full/package.nix
@@ -0,0 +1,11 @@
+{
+  mkosi,
+  ...
+}@args:
+
+mkosi.override (
+  {
+    withQemu = true;
+  }
+  // removeAttrs args [ "mkosi" ]
+)
diff --git a/pkgs/by-name/mt/mtr-gui/package.nix b/pkgs/by-name/mt/mtr-gui/package.nix
new file mode 100644
index 000000000000..65d49687e7ba
--- /dev/null
+++ b/pkgs/by-name/mt/mtr-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  mtr,
+  ...
+}@args:
+
+mtr.override (
+  {
+    withGtk = true;
+  }
+  // removeAttrs args [ "mtr" ]
+)
diff --git a/pkgs/by-name/ne/nest-mpi/package.nix b/pkgs/by-name/ne/nest-mpi/package.nix
new file mode 100644
index 000000000000..42379ebea9ae
--- /dev/null
+++ b/pkgs/by-name/ne/nest-mpi/package.nix
@@ -0,0 +1,11 @@
+{
+  nest,
+  ...
+}@args:
+
+nest.override (
+  {
+    withMpi = true;
+  }
+  // removeAttrs args [ "nest" ]
+)
diff --git a/pkgs/by-name/ne/neuron-mpi/package.nix b/pkgs/by-name/ne/neuron-mpi/package.nix
new file mode 100644
index 000000000000..68f1ceb15d58
--- /dev/null
+++ b/pkgs/by-name/ne/neuron-mpi/package.nix
@@ -0,0 +1,11 @@
+{
+  neuron,
+  ...
+}@args:
+
+neuron.override (
+  {
+    useMpi = true;
+  }
+  // removeAttrs args [ "neuron" ]
+)
diff --git a/pkgs/by-name/ni/nix-info-tested/package.nix b/pkgs/by-name/ni/nix-info-tested/package.nix
new file mode 100644
index 000000000000..2ea8125437b6
--- /dev/null
+++ b/pkgs/by-name/ni/nix-info-tested/package.nix
@@ -0,0 +1,11 @@
+{
+  nix-info,
+  ...
+}@args:
+
+nix-info.override (
+  {
+    doCheck = true;
+  }
+  // removeAttrs args [ "nix-info" ]
+)
diff --git a/pkgs/by-name/nv/nv-codec-headers-10/package.nix b/pkgs/by-name/nv/nv-codec-headers-10/package.nix
new file mode 100644
index 000000000000..5941be15d5ba
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-10/package.nix
@@ -0,0 +1,11 @@
+{
+  nv-codec-headers,
+  ...
+}@args:
+
+nv-codec-headers.override (
+  {
+    majorVersion = "10";
+  }
+  // removeAttrs args [ "nv-codec-headers" ]
+)
diff --git a/pkgs/by-name/nv/nv-codec-headers-11/package.nix b/pkgs/by-name/nv/nv-codec-headers-11/package.nix
new file mode 100644
index 000000000000..1092b87acb8f
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-11/package.nix
@@ -0,0 +1,11 @@
+{
+  nv-codec-headers,
+  ...
+}@args:
+
+nv-codec-headers.override (
+  {
+    majorVersion = "11";
+  }
+  // removeAttrs args [ "nv-codec-headers" ]
+)
diff --git a/pkgs/by-name/nv/nv-codec-headers-12/package.nix b/pkgs/by-name/nv/nv-codec-headers-12/package.nix
new file mode 100644
index 000000000000..c8328f703ac9
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-12/package.nix
@@ -0,0 +1,11 @@
+{
+  nv-codec-headers,
+  ...
+}@args:
+
+nv-codec-headers.override (
+  {
+    majorVersion = "12";
+  }
+  // removeAttrs args [ "nv-codec-headers" ]
+)
diff --git a/pkgs/by-name/nv/nv-codec-headers-9/package.nix b/pkgs/by-name/nv/nv-codec-headers-9/package.nix
new file mode 100644
index 000000000000..40eee509488d
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-9/package.nix
@@ -0,0 +1,11 @@
+{
+  nv-codec-headers,
+  ...
+}@args:
+
+nv-codec-headers.override (
+  {
+    majorVersion = "9";
+  }
+  // removeAttrs args [ "nv-codec-headers" ]
+)
diff --git a/pkgs/by-name/op/open-vm-tools-headless/package.nix b/pkgs/by-name/op/open-vm-tools-headless/package.nix
new file mode 100644
index 000000000000..5592f38d3835
--- /dev/null
+++ b/pkgs/by-name/op/open-vm-tools-headless/package.nix
@@ -0,0 +1,11 @@
+{
+  open-vm-tools,
+  ...
+}@args:
+
+open-vm-tools.override (
+  {
+    withX = false;
+  }
+  // removeAttrs args [ "open-vm-tools" ]
+)
diff --git a/pkgs/by-name/op/openblasCompat/package.nix b/pkgs/by-name/op/openblasCompat/package.nix
new file mode 100644
index 000000000000..1a1f8986591b
--- /dev/null
+++ b/pkgs/by-name/op/openblasCompat/package.nix
@@ -0,0 +1,11 @@
+{
+  openblas,
+  ...
+}@args:
+
+openblas.override (
+  {
+    blas64 = false;
+  }
+  // removeAttrs args [ "openblas" ]
+)
diff --git a/pkgs/by-name/op/opensplatWithCuda/package.nix b/pkgs/by-name/op/opensplatWithCuda/package.nix
new file mode 100644
index 000000000000..67f61bcff582
--- /dev/null
+++ b/pkgs/by-name/op/opensplatWithCuda/package.nix
@@ -0,0 +1,11 @@
+{
+  opensplat,
+  ...
+}@args:
+
+opensplat.override (
+  {
+    cudaSupport = true;
+  }
+  // removeAttrs args [ "opensplat" ]
+)
diff --git a/pkgs/by-name/op/opensplatWithRocm/package.nix b/pkgs/by-name/op/opensplatWithRocm/package.nix
new file mode 100644
index 000000000000..1567895619f9
--- /dev/null
+++ b/pkgs/by-name/op/opensplatWithRocm/package.nix
@@ -0,0 +1,11 @@
+{
+  opensplat,
+  ...
+}@args:
+
+opensplat.override (
+  {
+    rocmSupport = true;
+  }
+  // removeAttrs args [ "opensplat" ]
+)
diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
new file mode 100644
index 000000000000..91e2b341bd1b
--- /dev/null
+++ b/pkgs/by-name/op/ophcrack-cli/package.nix
@@ -0,0 +1,11 @@
+{
+  ophcrack,
+  ...
+}@args:
+
+ophcrack.override (
+  {
+    enableGui = false;
+  }
+  // removeAttrs args [ "ophcrack" ]
+)
diff --git a/pkgs/by-name/op/opnplug/package.nix b/pkgs/by-name/op/opnplug/package.nix
new file mode 100644
index 000000000000..5d1f86673382
--- /dev/null
+++ b/pkgs/by-name/op/opnplug/package.nix
@@ -0,0 +1,11 @@
+{
+  adlplug,
+  ...
+}@args:
+
+adlplug.override (
+  {
+    type = "OPN";
+  }
+  // removeAttrs args [ "adlplug" ]
+)
diff --git a/pkgs/by-name/p4/p4est-dbg/package.nix b/pkgs/by-name/p4/p4est-dbg/package.nix
new file mode 100644
index 000000000000..a5c004ef16f7
--- /dev/null
+++ b/pkgs/by-name/p4/p4est-dbg/package.nix
@@ -0,0 +1,11 @@
+{
+  p4est,
+  ...
+}@args:
+
+p4est.override (
+  {
+    debug = true;
+  }
+  // removeAttrs args [ "p4est" ]
+)
diff --git a/pkgs/by-name/p4/p4est-sc-dbg/package.nix b/pkgs/by-name/p4/p4est-sc-dbg/package.nix
new file mode 100644
index 000000000000..929d27dbe431
--- /dev/null
+++ b/pkgs/by-name/p4/p4est-sc-dbg/package.nix
@@ -0,0 +1,11 @@
+{
+  p4est-sc,
+  ...
+}@args:
+
+p4est-sc.override (
+  {
+    debug = true;
+  }
+  // removeAttrs args [ "p4est-sc" ]
+)
diff --git a/pkgs/by-name/pg/pgadmin4-desktopmode/package.nix b/pkgs/by-name/pg/pgadmin4-desktopmode/package.nix
new file mode 100644
index 000000000000..f78517b04840
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4-desktopmode/package.nix
@@ -0,0 +1,11 @@
+{
+  pgadmin4,
+  ...
+}@args:
+
+pgadmin4.override (
+  {
+    server-mode = false;
+  }
+  // removeAttrs args [ "pgadmin4" ]
+)
diff --git a/pkgs/by-name/pi/pinegrow6/package.nix b/pkgs/by-name/pi/pinegrow6/package.nix
new file mode 100644
index 000000000000..cd308d3e83e9
--- /dev/null
+++ b/pkgs/by-name/pi/pinegrow6/package.nix
@@ -0,0 +1,11 @@
+{
+  pinegrow,
+  ...
+}@args:
+
+pinegrow.override (
+  {
+    pinegrowVersion = "6";
+  }
+  // removeAttrs args [ "pinegrow" ]
+)
diff --git a/pkgs/by-name/pm/pmars-x11/package.nix b/pkgs/by-name/pm/pmars-x11/package.nix
new file mode 100644
index 000000000000..3bcabd37e85f
--- /dev/null
+++ b/pkgs/by-name/pm/pmars-x11/package.nix
@@ -0,0 +1,11 @@
+{
+  pmars,
+  ...
+}@args:
+
+pmars.override (
+  {
+    enableXwinGraphics = true;
+  }
+  // removeAttrs args [ "pmars" ]
+)
diff --git a/pkgs/by-name/po/pokerth-server/package.nix b/pkgs/by-name/po/pokerth-server/package.nix
new file mode 100644
index 000000000000..6c6254fbe204
--- /dev/null
+++ b/pkgs/by-name/po/pokerth-server/package.nix
@@ -0,0 +1,11 @@
+{
+  pokerth,
+  ...
+}@args:
+
+pokerth.override (
+  {
+    target = "server";
+  }
+  // removeAttrs args [ "pokerth" ]
+)
diff --git a/pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix
new file mode 100644
index 000000000000..5d096d5e6c0e
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix
@@ -0,0 +1,11 @@
+{
+  qbittorrent-enhanced,
+  ...
+}@args:
+
+qbittorrent-enhanced.override (
+  {
+    guiSupport = false;
+  }
+  // removeAttrs args [ "qbittorrent-enhanced" ]
+)
diff --git a/pkgs/by-name/qb/qbittorrent-nox/package.nix b/pkgs/by-name/qb/qbittorrent-nox/package.nix
new file mode 100644
index 000000000000..4e6591f605c3
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent-nox/package.nix
@@ -0,0 +1,11 @@
+{
+  qbittorrent,
+  ...
+}@args:
+
+qbittorrent.override (
+  {
+    guiSupport = false;
+  }
+  // removeAttrs args [ "qbittorrent" ]
+)
diff --git a/pkgs/by-name/qm/qmplay2-qt5/package.nix b/pkgs/by-name/qm/qmplay2-qt5/package.nix
new file mode 100644
index 000000000000..970da08ad96d
--- /dev/null
+++ b/pkgs/by-name/qm/qmplay2-qt5/package.nix
@@ -0,0 +1,11 @@
+{
+  qmplay2,
+  ...
+}@args:
+
+qmplay2.override (
+  {
+    qtVersion = "5";
+  }
+  // removeAttrs args [ "qmplay2" ]
+)
diff --git a/pkgs/by-name/qm/qmplay2-qt6/package.nix b/pkgs/by-name/qm/qmplay2-qt6/package.nix
new file mode 100644
index 000000000000..a6402082a29a
--- /dev/null
+++ b/pkgs/by-name/qm/qmplay2-qt6/package.nix
@@ -0,0 +1,11 @@
+{
+  qmplay2,
+  ...
+}@args:
+
+qmplay2.override (
+  {
+    qtVersion = "6";
+  }
+  // removeAttrs args [ "qmplay2" ]
+)
diff --git a/pkgs/by-name/ra/raxml-mpi/package.nix b/pkgs/by-name/ra/raxml-mpi/package.nix
new file mode 100644
index 000000000000..ecec1b295ee5
--- /dev/null
+++ b/pkgs/by-name/ra/raxml-mpi/package.nix
@@ -0,0 +1,11 @@
+{
+  raxml,
+  ...
+}@args:
+
+raxml.override (
+  {
+    useMpi = true;
+  }
+  // removeAttrs args [ "raxml" ]
+)
diff --git a/pkgs/by-name/re/recoll-nox/package.nix b/pkgs/by-name/re/recoll-nox/package.nix
new file mode 100644
index 000000000000..36fceffab3f1
--- /dev/null
+++ b/pkgs/by-name/re/recoll-nox/package.nix
@@ -0,0 +1,11 @@
+{
+  recoll,
+  ...
+}@args:
+
+recoll.override (
+  {
+    withGui = false;
+  }
+  // removeAttrs args [ "recoll" ]
+)
diff --git a/pkgs/by-name/rs/rstudio-server/package.nix b/pkgs/by-name/rs/rstudio-server/package.nix
new file mode 100644
index 000000000000..b9990be817e1
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio-server/package.nix
@@ -0,0 +1,11 @@
+{
+  rstudio,
+  ...
+}@args:
+
+rstudio.override (
+  {
+    server = true;
+  }
+  // removeAttrs args [ "rstudio" ]
+)
diff --git a/pkgs/by-name/rs/rstudioServerWrapper/package.nix b/pkgs/by-name/rs/rstudioServerWrapper/package.nix
new file mode 100644
index 000000000000..4a109ba3c8c4
--- /dev/null
+++ b/pkgs/by-name/rs/rstudioServerWrapper/package.nix
@@ -0,0 +1,15 @@
+{
+  rstudioWrapper,
+  rstudio-server,
+  ...
+}@args:
+
+rstudioWrapper.override (
+  {
+    rstudio = rstudio-server;
+  }
+  // removeAttrs args [
+    "rstudioWrapper"
+    "rstudio-server"
+  ]
+)
diff --git a/pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix b/pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix
new file mode 100644
index 000000000000..5e9d233fdd78
--- /dev/null
+++ b/pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix
@@ -0,0 +1,11 @@
+{
+  rust-jemalloc-sys,
+  ...
+}@args:
+
+rust-jemalloc-sys.override (
+  {
+    unprefixed = true;
+  }
+  // removeAttrs args [ "rust-jemalloc-sys" ]
+)
diff --git a/pkgs/by-name/ru/rusty-psn-gui/package.nix b/pkgs/by-name/ru/rusty-psn-gui/package.nix
new file mode 100644
index 000000000000..89ed0e09b670
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-psn-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  rusty-psn,
+  ...
+}@args:
+
+rusty-psn.override (
+  {
+    withGui = true;
+  }
+  // removeAttrs args [ "rusty-psn" ]
+)
diff --git a/pkgs/by-name/se/seabios-coreboot/package.nix b/pkgs/by-name/se/seabios-coreboot/package.nix
new file mode 100644
index 000000000000..dbe93ab6ef25
--- /dev/null
+++ b/pkgs/by-name/se/seabios-coreboot/package.nix
@@ -0,0 +1,11 @@
+{
+  seabios,
+  ...
+}@args:
+
+seabios.override (
+  {
+    ___build-type = "coreboot";
+  }
+  // removeAttrs args [ "seabios" ]
+)
diff --git a/pkgs/by-name/se/seabios-csm/package.nix b/pkgs/by-name/se/seabios-csm/package.nix
new file mode 100644
index 000000000000..c23cb7f75a22
--- /dev/null
+++ b/pkgs/by-name/se/seabios-csm/package.nix
@@ -0,0 +1,11 @@
+{
+  seabios,
+  ...
+}@args:
+
+seabios.override (
+  {
+    ___build-type = "csm";
+  }
+  // removeAttrs args [ "seabios" ]
+)
diff --git a/pkgs/by-name/se/seabios-qemu/package.nix b/pkgs/by-name/se/seabios-qemu/package.nix
new file mode 100644
index 000000000000..3b142440a0aa
--- /dev/null
+++ b/pkgs/by-name/se/seabios-qemu/package.nix
@@ -0,0 +1,11 @@
+{
+  seabios,
+  ...
+}@args:
+
+seabios.override (
+  {
+    ___build-type = "qemu";
+  }
+  // removeAttrs args [ "seabios" ]
+)
diff --git a/pkgs/by-name/st/strongswanNM/package.nix b/pkgs/by-name/st/strongswanNM/package.nix
new file mode 100644
index 000000000000..35d2a9c94d39
--- /dev/null
+++ b/pkgs/by-name/st/strongswanNM/package.nix
@@ -0,0 +1,11 @@
+{
+  strongswan,
+  ...
+}@args:
+
+strongswan.override (
+  {
+    enableNetworkManager = true;
+  }
+  // removeAttrs args [ "strongswan" ]
+)
diff --git a/pkgs/by-name/st/strongswanTNC/package.nix b/pkgs/by-name/st/strongswanTNC/package.nix
new file mode 100644
index 000000000000..d72fbf9a784b
--- /dev/null
+++ b/pkgs/by-name/st/strongswanTNC/package.nix
@@ -0,0 +1,11 @@
+{
+  strongswan,
+  ...
+}@args:
+
+strongswan.override (
+  {
+    enableTNC = true;
+  }
+  // removeAttrs args [ "strongswan" ]
+)
diff --git a/pkgs/by-name/st/strongswanTPM/package.nix b/pkgs/by-name/st/strongswanTPM/package.nix
new file mode 100644
index 000000000000..fe68c26d5274
--- /dev/null
+++ b/pkgs/by-name/st/strongswanTPM/package.nix
@@ -0,0 +1,11 @@
+{
+  strongswan,
+  ...
+}@args:
+
+strongswan.override (
+  {
+    enableTPM2 = true;
+  }
+  // removeAttrs args [ "strongswan" ]
+)
diff --git a/pkgs/by-name/su/supercollider_scel/package.nix b/pkgs/by-name/su/supercollider_scel/package.nix
new file mode 100644
index 000000000000..9c918b87ee90
--- /dev/null
+++ b/pkgs/by-name/su/supercollider_scel/package.nix
@@ -0,0 +1,11 @@
+{
+  supercollider,
+  ...
+}@args:
+
+supercollider.override (
+  {
+    useSCEL = true;
+  }
+  // removeAttrs args [ "supercollider" ]
+)
diff --git a/pkgs/by-name/sw/swi-prolog-gui/package.nix b/pkgs/by-name/sw/swi-prolog-gui/package.nix
new file mode 100644
index 000000000000..b2ea466b32e2
--- /dev/null
+++ b/pkgs/by-name/sw/swi-prolog-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  swi-prolog,
+  ...
+}@args:
+
+swi-prolog.override (
+  {
+    withGui = true;
+  }
+  // removeAttrs args [ "swi-prolog" ]
+)
diff --git a/pkgs/by-name/sy/synergyWithoutGUI/package.nix b/pkgs/by-name/sy/synergyWithoutGUI/package.nix
new file mode 100644
index 000000000000..93e6a9afcf3e
--- /dev/null
+++ b/pkgs/by-name/sy/synergyWithoutGUI/package.nix
@@ -0,0 +1,11 @@
+{
+  synergy,
+  ...
+}@args:
+
+synergy.override (
+  {
+    withGUI = false;
+  }
+  // removeAttrs args [ "synergy" ]
+)
diff --git a/pkgs/by-name/te/teeworlds-server/package.nix b/pkgs/by-name/te/teeworlds-server/package.nix
new file mode 100644
index 000000000000..bcbaafdc7de8
--- /dev/null
+++ b/pkgs/by-name/te/teeworlds-server/package.nix
@@ -0,0 +1,11 @@
+{
+  teeworlds,
+  ...
+}@args:
+
+teeworlds.override (
+  {
+    buildClient = false;
+  }
+  // removeAttrs args [ "teeworlds" ]
+)
diff --git a/pkgs/by-name/te/testdisk-qt/package.nix b/pkgs/by-name/te/testdisk-qt/package.nix
new file mode 100644
index 000000000000..6fb259660bc8
--- /dev/null
+++ b/pkgs/by-name/te/testdisk-qt/package.nix
@@ -0,0 +1,11 @@
+{
+  testdisk,
+  ...
+}@args:
+
+testdisk.override (
+  {
+    enableQt = true;
+  }
+  // removeAttrs args [ "testdisk" ]
+)
diff --git a/pkgs/by-name/te/texinfoInteractive/package.nix b/pkgs/by-name/te/texinfoInteractive/package.nix
new file mode 100644
index 000000000000..829803c96461
--- /dev/null
+++ b/pkgs/by-name/te/texinfoInteractive/package.nix
@@ -0,0 +1,11 @@
+{
+  texinfo,
+  ...
+}@args:
+
+texinfo.override (
+  {
+    interactive = true;
+  }
+  // removeAttrs args [ "texinfo" ]
+)
diff --git a/pkgs/by-name/tr/trackma-curses/package.nix b/pkgs/by-name/tr/trackma-curses/package.nix
new file mode 100644
index 000000000000..976cf34fb630
--- /dev/null
+++ b/pkgs/by-name/tr/trackma-curses/package.nix
@@ -0,0 +1,11 @@
+{
+  trackma,
+  ...
+}@args:
+
+trackma.override (
+  {
+    withCurses = true;
+  }
+  // removeAttrs args [ "trackma" ]
+)
diff --git a/pkgs/by-name/tr/trackma-gtk/package.nix b/pkgs/by-name/tr/trackma-gtk/package.nix
new file mode 100644
index 000000000000..4a0a0c2935b8
--- /dev/null
+++ b/pkgs/by-name/tr/trackma-gtk/package.nix
@@ -0,0 +1,11 @@
+{
+  trackma,
+  ...
+}@args:
+
+trackma.override (
+  {
+    withGTK = true;
+  }
+  // removeAttrs args [ "trackma" ]
+)
diff --git a/pkgs/by-name/tr/trackma-qt/package.nix b/pkgs/by-name/tr/trackma-qt/package.nix
new file mode 100644
index 000000000000..8840b4542a19
--- /dev/null
+++ b/pkgs/by-name/tr/trackma-qt/package.nix
@@ -0,0 +1,11 @@
+{
+  trackma,
+  ...
+}@args:
+
+trackma.override (
+  {
+    withQT = true;
+  }
+  // removeAttrs args [ "trackma" ]
+)
diff --git a/pkgs/by-name/tr/trilinos-mpi/package.nix b/pkgs/by-name/tr/trilinos-mpi/package.nix
new file mode 100644
index 000000000000..e48b297018f8
--- /dev/null
+++ b/pkgs/by-name/tr/trilinos-mpi/package.nix
@@ -0,0 +1,11 @@
+{
+  trilinos,
+  ...
+}@args:
+
+trilinos.override (
+  {
+    withMPI = true;
+  }
+  // removeAttrs args [ "trilinos" ]
+)
diff --git a/pkgs/by-name/tr/truecrack-cuda/package.nix b/pkgs/by-name/tr/truecrack-cuda/package.nix
new file mode 100644
index 000000000000..48aea84f7520
--- /dev/null
+++ b/pkgs/by-name/tr/truecrack-cuda/package.nix
@@ -0,0 +1,11 @@
+{
+  truecrack,
+  ...
+}@args:
+
+truecrack.override (
+  {
+    cudaSupport = true;
+  }
+  // removeAttrs args [ "truecrack" ]
+)
diff --git a/pkgs/by-name/tt/ttfautohint-nox/package.nix b/pkgs/by-name/tt/ttfautohint-nox/package.nix
new file mode 100644
index 000000000000..9042adfb5755
--- /dev/null
+++ b/pkgs/by-name/tt/ttfautohint-nox/package.nix
@@ -0,0 +1,11 @@
+{
+  ttfautohint,
+  ...
+}@args:
+
+ttfautohint.override (
+  {
+    enableGUI = false;
+  }
+  // removeAttrs args [ "ttfautohint" ]
+)
diff --git a/pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix b/pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix
new file mode 100644
index 000000000000..5c8c9da06cc4
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix
@@ -0,0 +1,11 @@
+{
+  uutils-coreutils,
+  ...
+}@args:
+
+uutils-coreutils.override (
+  {
+    prefix = null;
+  }
+  // removeAttrs args [ "uutils-coreutils" ]
+)
diff --git a/pkgs/by-name/va/vanillara/package.nix b/pkgs/by-name/va/vanillara/package.nix
new file mode 100644
index 000000000000..79fcbcfba682
--- /dev/null
+++ b/pkgs/by-name/va/vanillara/package.nix
@@ -0,0 +1,11 @@
+{
+  vanillatd,
+  ...
+}@args:
+
+vanillatd.override (
+  {
+    appName = "vanillara";
+  }
+  // removeAttrs args [ "vanillatd" ]
+)
diff --git a/pkgs/by-name/va/vaultwarden-mysql/package.nix b/pkgs/by-name/va/vaultwarden-mysql/package.nix
new file mode 100644
index 000000000000..fa362b38b883
--- /dev/null
+++ b/pkgs/by-name/va/vaultwarden-mysql/package.nix
@@ -0,0 +1,11 @@
+{
+  vaultwarden,
+  ...
+}@args:
+
+vaultwarden.override (
+  {
+    dbBackend = "mysql";
+  }
+  // removeAttrs args [ "vaultwarden" ]
+)
diff --git a/pkgs/by-name/va/vaultwarden-postgresql/package.nix b/pkgs/by-name/va/vaultwarden-postgresql/package.nix
new file mode 100644
index 000000000000..8b1dad8adba5
--- /dev/null
+++ b/pkgs/by-name/va/vaultwarden-postgresql/package.nix
@@ -0,0 +1,11 @@
+{
+  vaultwarden,
+  ...
+}@args:
+
+vaultwarden.override (
+  {
+    dbBackend = "postgresql";
+  }
+  // removeAttrs args [ "vaultwarden" ]
+)
diff --git a/pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix b/pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix
new file mode 100644
index 000000000000..66b74478d8f3
--- /dev/null
+++ b/pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix
@@ -0,0 +1,11 @@
+{
+  vcpkg-tool,
+  ...
+}@args:
+
+vcpkg-tool.override (
+  {
+    doWrap = false;
+  }
+  // removeAttrs args [ "vcpkg-tool" ]
+)
diff --git a/pkgs/by-name/vl/vlc-bin-universal/package.nix b/pkgs/by-name/vl/vlc-bin-universal/package.nix
new file mode 100644
index 000000000000..53cbf358d3ba
--- /dev/null
+++ b/pkgs/by-name/vl/vlc-bin-universal/package.nix
@@ -0,0 +1,11 @@
+{
+  vlc-bin,
+  ...
+}@args:
+
+vlc-bin.override (
+  {
+    variant = "universal";
+  }
+  // removeAttrs args [ "vlc-bin" ]
+)
diff --git a/pkgs/by-name/vt/vtkWithQt6/package.nix b/pkgs/by-name/vt/vtkWithQt6/package.nix
new file mode 100644
index 000000000000..5673c7cf87b3
--- /dev/null
+++ b/pkgs/by-name/vt/vtkWithQt6/package.nix
@@ -0,0 +1,11 @@
+{
+  vtk,
+  ...
+}@args:
+
+vtk.override (
+  {
+    withQt6 = true;
+  }
+  // removeAttrs args [ "vtk" ]
+)
diff --git a/pkgs/by-name/wa/waydroid-nftables/package.nix b/pkgs/by-name/wa/waydroid-nftables/package.nix
new file mode 100644
index 000000000000..2bd25c46fa95
--- /dev/null
+++ b/pkgs/by-name/wa/waydroid-nftables/package.nix
@@ -0,0 +1,11 @@
+{
+  waydroid,
+  ...
+}@args:
+
+waydroid.override (
+  {
+    withNftables = true;
+  }
+  // removeAttrs args [ "waydroid" ]
+)
diff --git a/pkgs/by-name/wi/wireshark-cli/package.nix b/pkgs/by-name/wi/wireshark-cli/package.nix
new file mode 100644
index 000000000000..00e71d5882f5
--- /dev/null
+++ b/pkgs/by-name/wi/wireshark-cli/package.nix
@@ -0,0 +1,11 @@
+{
+  wireshark,
+  ...
+}@args:
+
+wireshark.override (
+  {
+    withQt = false;
+  }
+  // removeAttrs args [ "wireshark" ]
+)
diff --git a/pkgs/by-name/xg/xgboostWithCuda/package.nix b/pkgs/by-name/xg/xgboostWithCuda/package.nix
new file mode 100644
index 000000000000..143f617e41c2
--- /dev/null
+++ b/pkgs/by-name/xg/xgboostWithCuda/package.nix
@@ -0,0 +1,11 @@
+{
+  xgboost,
+  ...
+}@args:
+
+xgboost.override (
+  {
+    cudaSupport = true;
+  }
+  // removeAttrs args [ "xgboost" ]
+)
diff --git a/pkgs/by-name/ya/yarn-berry_3/package.nix b/pkgs/by-name/ya/yarn-berry_3/package.nix
new file mode 100644
index 000000000000..b5d31581b4bd
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry_3/package.nix
@@ -0,0 +1,11 @@
+{
+  yarn-berry,
+  ...
+}@args:
+
+yarn-berry.override (
+  {
+    berryVersion = 3;
+  }
+  // removeAttrs args [ "yarn-berry" ]
+)
diff --git a/pkgs/by-name/ya/yarn-berry_4/package.nix b/pkgs/by-name/ya/yarn-berry_4/package.nix
new file mode 100644
index 000000000000..a7ece8add0e9
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry_4/package.nix
@@ -0,0 +1,11 @@
+{
+  yarn-berry,
+  ...
+}@args:
+
+yarn-berry.override (
+  {
+    berryVersion = 4;
+  }
+  // removeAttrs args [ "yarn-berry" ]
+)
diff --git a/pkgs/by-name/ze/zeroc-ice-cpp11/package.nix b/pkgs/by-name/ze/zeroc-ice-cpp11/package.nix
new file mode 100644
index 000000000000..c082441ed013
--- /dev/null
+++ b/pkgs/by-name/ze/zeroc-ice-cpp11/package.nix
@@ -0,0 +1,11 @@
+{
+  zeroc-ice,
+  ...
+}@args:
+
+zeroc-ice.override (
+  {
+    cpp11 = true;
+  }
+  // removeAttrs args [ "zeroc-ice" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67cb683d23bc..bb421615aad3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -265,8 +265,6 @@ with pkgs;
 
   appimageTools = callPackage ../build-support/appimage { };
 
-  appimageupdate-qt = appimageupdate.override { withQtUI = true; };
-
   ensureNewerSourcesHook =
     { year }:
     makeSetupHook
@@ -314,10 +312,6 @@ with pkgs;
 
   buildLakePackage = callPackage ../build-support/lake { };
 
-  cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
-
-  cameractrls-gtk3 = cameractrls.override { withGtk = 3; };
-
   checkpointBuildTools = callPackage ../build-support/checkpoint-build.nix { };
 
   celeste-classic-pm = pkgs.celeste-classic.override {
@@ -352,8 +346,6 @@ with pkgs;
 
   inherit (gridlock) nyarr;
 
-  lshw-gui = lshw.override { withGUI = true; };
-
   kdePackages = callPackage ../kde { };
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
@@ -945,8 +937,6 @@ with pkgs;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
 
-  opnplug = adlplug.override { type = "OPN"; };
-
   aflplusplus = callPackage ../tools/security/aflplusplus { wine = null; };
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
@@ -958,9 +948,6 @@ with pkgs;
     akkuPackages
     ;
 
-  alice-tools-qt5 = alice-tools.override { withQt5 = true; };
-  alice-tools-qt6 = alice-tools.override { withQt6 = true; };
-
   auditwheel = with python3Packages; toPythonApplication auditwheel;
 
   btcli = with python3Packages; toPythonApplication bittensor;
@@ -986,19 +973,11 @@ with pkgs;
     crate = "api";
   };
 
-  htop-vim = htop.override { withVimKeys = true; };
-
   inherit (callPackages ../tools/networking/iroh/default.nix { })
     iroh-relay
     iroh-dns-server
     ;
 
-  kanata-with-cmd = kanata.override { withCmd = true; };
-
-  linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
-
-  mkosi-full = mkosi.override { withQemu = true; };
-
   openusd = python3Packages.openusd.override {
     withTools = true;
     withUsdView = true;
@@ -1031,8 +1010,6 @@ with pkgs;
 
   vprof = with python3Packages; toPythonApplication vprof;
 
-  waydroid-nftables = waydroid.override { withNftables = true; };
-
   winbox = winbox4;
 
   bump2version = with python3Packages; toPythonApplication bump2version;
@@ -1105,9 +1082,6 @@ with pkgs;
     else
       throw "Don't know 32-bit platform for cross from: ${stdenv.hostPlatform.stdenv}";
 
-  fceux-qt5 = fceux.override { ___qtVersion = "5"; };
-  fceux-qt6 = fceux.override { ___qtVersion = "6"; };
-
   mame-tools = lib.addMetaAttrs {
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
@@ -1237,10 +1211,6 @@ with pkgs;
     };
   };
 
-  arduino = arduino-core.override { withGui = true; };
-
-  arpack-mpi = arpack.override { useMpi = true; };
-
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
@@ -1310,8 +1280,6 @@ with pkgs;
 
   foxdot = with python3Packages; toPythonApplication foxdot;
 
-  fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
-
   gams = callPackage ../tools/misc/gams (config.gams or { });
 
   gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
@@ -1320,8 +1288,6 @@ with pkgs;
 
   glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
 
-  go2tv-lite = go2tv.override { withGui = false; };
-
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
   hwi = with python3Packages; toPythonApplication hwi;
@@ -1394,11 +1360,6 @@ with pkgs;
 
   blockdiag = with python3Packages; toPythonApplication blockdiag;
 
-  bogofilter-sqlite = bogofilter.override { database = sqlite; };
-  bogofilter-db = bogofilter.override { database = db; };
-
-  bozohttpd-minimal = bozohttpd.override { minimal = true; };
-
   cabal2nix-unwrapped = haskell.lib.compose.justStaticExecutables (
     haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix
   );
@@ -1501,8 +1462,6 @@ with pkgs;
 
   ### TOOLS/TYPESETTING/TEX
 
-  dblatexFull = dblatex.override { enableAllFeatures = true; };
-
   latex2mathml = with python3Packages; toPythonApplication latex2mathml;
 
   pgf = pgf2;
@@ -1587,10 +1546,6 @@ with pkgs;
 
   nltk-data = recurseIntoAttrs (callPackage ../tools/text/nltk-data { });
 
-  seabios-coreboot = seabios.override { ___build-type = "coreboot"; };
-  seabios-csm = seabios.override { ___build-type = "csm"; };
-  seabios-qemu = seabios.override { ___build-type = "qemu"; };
-
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
   nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
@@ -1636,14 +1591,10 @@ with pkgs;
 
   binlore = callPackage ../development/tools/analysis/binlore { };
 
-  davix-copy = davix.override { enableThirdPartyCopy = true; };
-
   libceph = ceph.lib;
   ceph-client = ceph.client;
   ceph-dev = ceph;
 
-  colord-gtk4 = colord-gtk.override { withGtk4 = true; };
-
   connmanFull = connman.override {
     # TODO: Why is this in `connmanFull` and not the default build? See TODO in
     # nixos/modules/services/networking/connman.nix (near the assertions)
@@ -1831,8 +1782,6 @@ with pkgs;
 
   uusi = haskell.lib.compose.justStaticExecutables haskellPackages.uusi;
 
-  uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
-
   xkcdpass = with python3Packages; toPythonApplication xkcdpass;
 
   zonemaster-cli = perlPackages.ZonemasterCLI;
@@ -1905,8 +1854,6 @@ with pkgs;
   };
   gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix { };
 
-  gawkInteractive = gawk.override { interactive = true; };
-
   gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
 
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
@@ -1979,8 +1926,6 @@ with pkgs;
 
   google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
 
-  gparted-full = gparted.override { withAllTools = true; };
-
   gdown = with python3Packages; toPythonApplication gdown;
 
   gprof2dot = with python3Packages; toPythonApplication gprof2dot;
@@ -2121,8 +2066,6 @@ with pkgs;
 
   lean = lean4;
 
-  limine-full = limine.override { enableAll = true; };
-
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
     # https://www.elastic.co/support/matrix#logstash-and-jvm
     jre = jdk11_headless;
@@ -2134,8 +2077,6 @@ with pkgs;
   };
   logstash = logstash7;
 
-  lagrange-tui = lagrange.override { enableTUI = true; };
-
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
@@ -2257,11 +2198,6 @@ with pkgs;
     eri3PureSh = false;
   };
 
-  libportal-gtk3 = libportal.override { variant = "gtk3"; };
-  libportal-gtk4 = libportal.override { variant = "gtk4"; };
-  libportal-qt5 = libportal.override { variant = "qt5"; };
-  libportal-qt6 = libportal.override { variant = "qt6"; };
-
   licensee = callPackage ../tools/package-management/licensee { };
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
@@ -2276,8 +2212,6 @@ with pkgs;
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
-  miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
-
   mitmproxy = with python3Packages; toPythonApplication mitmproxy;
 
   mjpegtoolsFull = mjpegtools.override {
@@ -2286,8 +2220,6 @@ with pkgs;
 
   molecule = with python3Packages; toPythonApplication molecule;
 
-  mtr-gui = mtr.override { withGtk = true; };
-
   multitran = recurseIntoAttrs (
     let
       callPackage = newScope pkgs.multitran;
@@ -2325,8 +2257,6 @@ with pkgs;
     withDpi = false;
   };
 
-  libnma-gtk4 = libnma.override { withGtk4 = true; };
-
   inherit (callPackages ../servers/nextcloud { })
     nextcloud33
     nextcloud34
@@ -2365,8 +2295,6 @@ with pkgs;
 
   ome_zarr = with python3Packages; toPythonApplication ome-zarr;
 
-  ophcrack-cli = ophcrack.override { enableGui = false; };
-
   openbaoPlugins = callPackage ../by-name/op/openbao/plugins.nix { };
 
   openntpd_nixos = openntpd.override {
@@ -2556,8 +2484,6 @@ with pkgs;
     opensslSupport = false;
   };
 
-  recoll-nox = recoll.override { withGui = false; };
-
   reptor = with python3.pkgs; toPythonApplication reptor;
 
   inherit (callPackage ../development/misc/resholve { })
@@ -2640,10 +2566,6 @@ with pkgs;
 
   stutter = haskell.lib.compose.justStaticExecutables haskellPackages.stutter;
 
-  strongswanTNC = strongswan.override { enableTNC = true; };
-  strongswanTPM = strongswan.override { enableTPM2 = true; };
-  strongswanNM = strongswan.override { enableNetworkManager = true; };
-
   stylish-haskell = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-haskell;
 
   su = shadow.su;
@@ -2668,12 +2590,6 @@ with pkgs;
     withPlymouth = true;
   };
 
-  trackma-curses = trackma.override { withCurses = true; };
-
-  trackma-gtk = trackma.override { withGTK = true; };
-
-  trackma-qt = trackma.override { withQT = true; };
-
   trezorctl =
     with python3Packages;
     toPythonApplication (
@@ -2692,8 +2608,6 @@ with pkgs;
 
   trytond = with python3Packages; toPythonApplication trytond;
 
-  ttfautohint-nox = ttfautohint.override { enableGUI = false; };
-
   uftraceFull = uftrace.override {
     withLuaJIT = true;
     withPython = true;
@@ -2720,12 +2634,8 @@ with pkgs;
     callPackage ../development/tools/continuous-integration/woodpecker/server.nix
       { };
 
-  testdisk-qt = testdisk.override { enableQt = true; };
-
   tweet-hs = haskell.lib.compose.justStaticExecutables haskellPackages.tweet-hs;
 
-  truecrack-cuda = truecrack.override { cudaSupport = true; };
-
   unbound-with-systemd = unbound.override {
     withSystemd = true;
   };
@@ -2773,11 +2683,9 @@ with pkgs;
 
   yapf = with python3Packages; toPythonApplication yapf;
 
-  yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
   yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
     yarn-berry = yarn-berry_4;
   };
-  yarn-berry_3 = yarn-berry.override { berryVersion = 3; };
   yarn-berry_3-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
     yarn-berry = yarn-berry_3;
   };
@@ -2853,9 +2761,6 @@ with pkgs;
   semeru-bin = semeru-bin-21;
   semeru-jre-bin = semeru-jre-bin-21;
 
-  adaptivecppWithCuda = adaptivecpp.override { cudaSupport = true; };
-  adaptivecppWithRocm = adaptivecpp.override { rocmSupport = true; };
-
   binaryen = callPackage ../development/compilers/binaryen {
     nodejs = nodejs-slim;
     inherit (python3Packages) filecheck;
@@ -2865,11 +2770,6 @@ with pkgs;
     inherit (llvmPackages) lld stdenv;
   };
 
-  colmapWithCuda = colmap.override { cudaSupport = true; };
-
-  opensplatWithRocm = opensplat.override { rocmSupport = true; };
-  opensplatWithCuda = opensplat.override { cudaSupport = true; };
-
   chickenPackages_4 = recurseIntoAttrs (callPackage ../development/compilers/chicken/4 { });
   chickenPackages_5 = recurseIntoAttrs (callPackage ../development/compilers/chicken/5 { });
   chickenPackages_6 = recurseIntoAttrs (callPackage ../development/compilers/chicken/6 { });
@@ -3362,12 +3262,6 @@ with pkgs;
     }
   );
 
-  ghdl-mcode = ghdl.override { backend = "mcode"; };
-
-  ghdl-gcc = ghdl.override { backend = "gcc"; };
-
-  ghdl-llvm = ghdl.override { backend = "llvm"; };
-
   ghdl-llvm-jit = ghdl.override { backend = "llvm-jit"; };
 
   gcc-arm-embedded = gcc-arm-embedded-15;
@@ -3848,8 +3742,6 @@ with pkgs;
     swiftpmDepsUpdater
     ;
 
-  swi-prolog-gui = swi-prolog.override { withGui = true; };
-
   teyjus = callPackage ../development/compilers/teyjus {
     inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
     stdenv = gcc14Stdenv;
@@ -3965,8 +3857,6 @@ with pkgs;
 
   ### DEVELOPMENT / INTERPRETERS
 
-  acl2-minimal = acl2.override { certifyBooks = false; };
-
   uiua-unstable = callPackage ../by-name/ui/uiua/package.nix { uiua_versionType = "unstable"; };
 
   # BQN interpreters and compilers
@@ -4337,8 +4227,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  supercollider_scel = supercollider.override { useSCEL = true; };
-
   supercolliderPlugins = recurseIntoAttrs {
     sc3-plugins = callPackage ../development/interpreters/supercollider/plugins/sc3-plugins.nix {
       fftw = fftwSinglePrec;
@@ -4451,8 +4339,6 @@ with pkgs;
 
   apacheKafka = apacheKafka_4_3;
 
-  libastyle = astyle.override { asLibrary = true; };
-
   aws-adfs = with python3Packages; toPythonApplication aws-adfs;
 
   electron-source = callPackage ../development/tools/electron { };
@@ -4969,7 +4855,6 @@ with pkgs;
     texinfo7
     ;
   texinfo = texinfo7;
-  texinfoInteractive = texinfo.override { interactive = true; };
 
   tflint-plugins = recurseIntoAttrs (callPackage ../development/tools/analysis/tflint-plugins { });
 
@@ -4980,16 +4865,12 @@ with pkgs;
     enablePythonApi = false;
   };
 
-  gdbHostCpuOnly = gdb.override { hostCpuOnly = true; };
-
   valgrind-light = (valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
     meta = oldAttrs.meta // {
       description = "${oldAttrs.meta.description} (without GDB)";
     };
   });
 
-  vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
-
   wild =
     let
       ldWrapper = ../build-support/bintools-wrapper/ld-wrapper.sh;
@@ -5083,8 +4964,6 @@ with pkgs;
 
   boost = boost191;
 
-  botanEsdm = botan3.override { withEsdm = true; };
-
   c-aresMinimal = callPackage ../by-name/c-/c-ares/package.nix { withCMake = false; };
 
   niv = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.niv);
@@ -5191,15 +5070,12 @@ with pkgs;
     ffmpeg-full
     ;
 
-  fftwSinglePrec = fftw.override { precision = "single"; };
   fftwFloat = fftwSinglePrec; # the configure option is just an alias
-  fftwLongDouble = fftw.override { precision = "long-double"; };
   # Need gcc >= 4.6.0 to build with FFTW with quad precision, but Darwin defaults to Clang
   fftwQuad = fftw.override {
     precision = "quad-precision";
     stdenv = gccStdenv;
   };
-  fftwMpi = fftw.override { enableMpi = true; };
 
   fltk_1_3-minimal = fltk_1_3.override {
     withGL = false;
@@ -5234,8 +5110,6 @@ with pkgs;
 
   gamt = callPackage ../by-name/am/amtterm/package.nix { withGamt = true; };
 
-  geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
-
   geoipWithDatabase = makeOverridable (callPackage ../by-name/ge/geoip/package.nix) {
     drvName = "geoip-tools";
     geoipDatabase = geolite-legacy;
@@ -5283,8 +5157,6 @@ with pkgs;
       }
   );
 
-  jsoncppSecureMemory = jsoncpp.override { secureMemory = true; };
-
   # Provided by libc on Operating Systems that use the Extensible Linker Format.
   elf-header = if stdenv.hostPlatform.isElf then null else elf-header-real;
 
@@ -5416,7 +5288,6 @@ with pkgs;
   gmime = gmime2;
 
   gmp = gmp6;
-  gmpxx = gmp.override { cxx = true; };
 
   #GMP ex-satellite, so better keep it near gmp
   # A GMP fork
@@ -5474,8 +5345,6 @@ with pkgs;
     withIcu = true;
   };
 
-  highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
-
   hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
 
   hunspellDictsChromium = recurseIntoAttrs (
@@ -5557,8 +5426,6 @@ with pkgs;
 
   itk = itk_5;
 
-  rust-jemalloc-sys-unprefixed = rust-jemalloc-sys.override { unprefixed = true; };
-
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
 
   libkrb5 = krb5; # TODO(de11n) Try to make krb5 reuse libkrb5 as a dependency
@@ -5593,8 +5460,6 @@ with pkgs;
     withSqlite = false;
   };
 
-  libdbusmenu-gtk3 = libdbusmenu.override { withGtk3 = true; };
-
   libdisplay-info_0_3 = callPackage ../by-name/li/libdisplay-info/0.3.nix { };
 
   dwarfdump = libdwarf.bin;
@@ -5687,7 +5552,6 @@ with pkgs;
 
   # also known as libturbojpeg
   libjpeg = libjpeg_turbo;
-  libjpeg8 = libjpeg_turbo.override { enableJpeg8 = true; };
 
   malcontent = callPackage ../development/libraries/malcontent { };
 
@@ -5708,8 +5572,6 @@ with pkgs;
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_1_x;
 
-  libubox-nossl = libubox.override { with_ustream_ssl = false; };
-
   libubox = callPackage ../development/libraries/libubox { with_ustream_ssl = true; };
 
   libubox-mbedtls = libubox.override {
@@ -5740,7 +5602,6 @@ with pkgs;
   );
 
   libva-minimal = callPackage ../development/libraries/libva { minimal = true; };
-  libva = libva-minimal.override { minimal = false; };
   libwpd = callPackage ../development/libraries/libwpd { };
 
   libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
@@ -5752,7 +5613,6 @@ with pkgs;
       fetchurl = stdenv.fetchurlBoot;
     };
   };
-  libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
 
   libxkbcommon = libxkbcommon_8;
 
@@ -5763,8 +5623,6 @@ with pkgs;
 
   luabind = callPackage ../development/libraries/luabind { lua = lua5_1; };
 
-  luabind_luajit = luabind.override { lua = luajit; };
-
   luksmeta = callPackage ../development/libraries/luksmeta {
     asciidoc = asciidoc-full;
   };
@@ -5888,10 +5746,6 @@ with pkgs;
       _: dicts
     );
 
-  nv-codec-headers-9 = nv-codec-headers.override { majorVersion = "9"; };
-  nv-codec-headers-10 = nv-codec-headers.override { majorVersion = "10"; };
-  nv-codec-headers-11 = nv-codec-headers.override { majorVersion = "11"; };
-  nv-codec-headers-12 = nv-codec-headers.override { majorVersion = "12"; };
   nv-codec-headers-13 = nv-codec-headers.override { majorVersion = "13"; };
 
   nvidiaCtkPackages = recurseIntoAttrs (
@@ -6321,8 +6175,6 @@ with pkgs;
     pythonSupport = true;
   };
 
-  vtkWithQt6 = vtk.override { withQt6 = true; };
-
   waylandpp = callPackage ../development/libraries/waylandpp {
     graphviz = graphviz-nox;
   };
@@ -6345,8 +6197,6 @@ with pkgs;
     libmagic = file;
   };
 
-  xgboostWithCuda = xgboost.override { cudaSupport = true; };
-
   zlib = callPackage ../development/libraries/zlib {
     stdenv =
       # zlib is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
@@ -6387,8 +6237,6 @@ with pkgs;
   # This should be kept updated to ensure the default zls version matches the default zig version.
   zls = zls_0_17;
 
-  libzint = zint-qt.override { withGUI = false; };
-
   aroccPackages = recurseIntoAttrs (callPackage ../development/compilers/arocc { });
   arocc = aroccPackages.latest;
 
@@ -6683,8 +6531,6 @@ with pkgs;
     packages = [ ];
   };
 
-  rstudioServerWrapper = rstudioWrapper.override { rstudio = rstudio-server; };
-
   rPackages =
     recurseIntoAttrsWith
       {
@@ -6863,8 +6709,6 @@ with pkgs;
     theme-spring = callPackage ../servers/icingaweb2/theme-spring { };
   };
 
-  inspircdMinimal = inspircd.override { extraModules = [ ]; };
-
   inherit (callPackages ../by-name/je/jetty { })
     jetty_12
     ;
@@ -7014,7 +6858,6 @@ with pkgs;
     mariadb_118
     ;
   mariadb = mariadb_114;
-  mariadb-embedded = mariadb.override { withEmbedded = true; };
 
   mongodb = hiPrio mongodb-7_0;
 
@@ -7244,11 +7087,6 @@ with pkgs;
       fusePackages.fuse_3
   );
 
-  gpm-ncurses = gpm.override { withNcurses = true; };
-
-  btop-cuda = btop.override { cudaSupport = true; };
-  btop-rocm = btop.override { rocmSupport = true; };
-
   ipu6ep-camera-hal = ipu6-camera-hal.override {
     ipuVersion = "ipu6ep";
   };
@@ -7268,11 +7106,6 @@ with pkgs;
 
   jool-cli = callPackage ../os-specific/linux/jool/cli.nix { };
 
-  libkrun-sev = libkrun.override { variant = "sev"; };
-  libkrun-tdx = libkrun.override { variant = "tdx"; };
-
-  lklWithFirewall = lkl.override { firewallSupport = true; };
-
   inherit (callPackages ../os-specific/linux/kernel-headers { inherit (pkgsBuildBuild) elf-header; })
     linuxHeaders
     makeLinuxHeaders
@@ -7408,8 +7241,6 @@ with pkgs;
     else
       unixtools.net-tools;
 
-  open-vm-tools-headless = open-vm-tools.override { withX = false; };
-
   pam =
     if stdenv.hostPlatform.isLinux then
       linux-pam
@@ -7643,8 +7474,6 @@ with pkgs;
 
   ### DATA
 
-  adwaita-qt6 = adwaita-qt.override { useQt6 = true; };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   inherit (callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook { })
@@ -7691,9 +7520,6 @@ with pkgs;
 
   spacx-gtk-theme = callPackage ../data/themes/gtk-theme-framework { theme = "spacx"; };
 
-  gruppled-white-cursors = gruppled-black-cursors.override { theme = "white"; };
-  gruppled-white-lite-cursors = gruppled-black-lite-cursors.override { theme = "white"; };
-
   iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix { });
 
   /**
@@ -7862,10 +7688,6 @@ with pkgs;
 
   arelle = with python3Packages; toPythonApplication arelle-release;
 
-  audacious = audacious-bare.override { withPlugins = true; };
-
-  bambootracker-qt6 = bambootracker.override { withQt6 = true; };
-
   backintime = backintime-qt;
 
   bespokesynth-with-vst2 = bespokesynth.override {
@@ -7917,8 +7739,6 @@ with pkgs;
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
-  codeblocksFull = codeblocks.override { contribPlugins = true; };
-
   darcs = haskell.lib.compose.disableCabalFlag "library" (
     haskell.lib.compose.justStaticExecutables haskellPackages.darcs
   );
@@ -7947,15 +7767,12 @@ with pkgs;
 
   djview4 = djview;
 
-  dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
-
   inherit (callPackage ../applications/virtualization/docker { })
     docker_25
     docker_29
     ;
 
   docker = docker_29;
-  docker-client = docker.override { clientOnly = true; };
 
   drawpile-server-headless = drawpile.override {
     buildClient = false;
@@ -8005,7 +7822,6 @@ with pkgs;
     withGtk3 = false;
     withGtk4 = true;
   };
-  firewalld-gui = firewalld.override { withGui = true; };
 
   fvwm = fvwm2;
 
@@ -8032,7 +7848,6 @@ with pkgs;
   };
 
   tshark = wireshark-cli;
-  wireshark-cli = wireshark.override { withQt = false; };
 
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
@@ -8172,7 +7987,6 @@ with pkgs;
 
   minari = python3Packages.toPythonApplication python3Packages.minari;
 
-  graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
   gpsbabel-gui = gpsbabel.override {
@@ -8280,8 +8094,6 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
-  jackmix_jack1 = jackmix.override { jack = jack1; };
-
   inherit (callPackage ../applications/networking/cluster/k3s { })
     k3s_1_34
     k3s_1_35
@@ -8362,8 +8174,6 @@ with pkgs;
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
-  mercurialFull = mercurial.override { fullBuild = true; };
-
   mopidyPackages = recurseIntoAttrs (
     callPackages ../applications/audio/mopidy {
       python = python3;
@@ -8428,8 +8238,6 @@ with pkgs;
 
   pijuice = with python3Packages; toPythonApplication pijuice;
 
-  pinegrow6 = pinegrow.override { pinegrowVersion = "6"; };
-
   pnglatex = with python3Packages; toPythonApplication pnglatex;
 
   polybarFull = polybar.override {
@@ -8503,10 +8311,6 @@ with pkgs;
   puredata-with-plugins =
     plugins: callPackage ../by-name/pu/puredata/wrapper.nix { inherit plugins; };
 
-  qbittorrent-nox = qbittorrent.override { guiSupport = false; };
-
-  qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
-
   qemu-python-utils = python3Packages.toPythonApplication (
     python3Packages.qemu.override {
       fuseSupport = true;
@@ -8524,9 +8328,6 @@ with pkgs;
 
   wrapQemuBinfmtP = callPackage ../by-name/qe/qemu/binfmt-p-wrapper.nix { };
 
-  qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
-  qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
-
   quasselClient = quassel.override {
     monolithic = false;
     client = true;
@@ -8590,8 +8391,6 @@ with pkgs;
     ;
   rke2 = rke2_stable;
 
-  rstudio-server = rstudio.override { server = true; };
-
   foks-server = foks.server;
 
   inherit (callPackages ../applications/radio/rtl-sdr { })
@@ -8602,8 +8401,6 @@ with pkgs;
 
   rtl-sdr = rtl-sdr-blog;
 
-  rusty-psn-gui = rusty-psn.override { withGui = true; };
-
   sable = callPackage ../by-name/ci/cinny/package.nix {
     pname = "sable";
     cinny-unwrapped = sable-unwrapped;
@@ -8620,8 +8417,6 @@ with pkgs;
 
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
 
-  lightdm_qt = lightdm.override { withQt5 = true; };
-
   super-slicer-beta = super-slicer.beta;
 
   super-slicer-latest = super-slicer.latest;
@@ -8674,8 +8469,6 @@ with pkgs;
     dbBackend = "postgresql";
   };
 
-  synergyWithoutGUI = synergy.override { withGUI = false; };
-
   taffybar = callPackage ../applications/window-managers/taffybar {
     inherit (haskellPackages) ghcWithPackages taffybar;
   };
@@ -8877,8 +8670,6 @@ with pkgs;
     }
   );
 
-  vlc-bin-universal = vlc-bin.override { variant = "universal"; };
-
   libvlc = vlc.override {
     withQt5 = false;
     onlyLibVLC = true;
@@ -9063,8 +8854,6 @@ with pkgs;
   zathura_mupdf = zathura.override { useMupdf = true; };
   zathura_poppler = zathura.override { useMupdf = false; };
 
-  zeroc-ice-cpp11 = zeroc-ice.override { cpp11 = true; };
-
   zed-editor-fhs = zed-editor.fhs;
 
   zynaddsubfx-fltk = zynaddsubfx.override {
@@ -9093,8 +8882,6 @@ with pkgs;
     withGui = false;
   };
 
-  gridcoin-researchd = gridcoin-research.override { withGui = false; };
-
   groestlcoind = groestlcoin.override {
     withGui = false;
   };
@@ -9130,10 +8917,6 @@ with pkgs;
     fteqcc
     ;
 
-  pmars-x11 = pmars.override { enableXwinGraphics = true; };
-
-  vanillara = vanillatd.override { appName = "vanillara"; };
-
   anki-utils = callPackage ../by-name/an/anki/addons/anki-utils.nix { };
   ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
 
@@ -9164,8 +8947,6 @@ with pkgs;
     ncurses = null;
   };
 
-  ddnet-server = ddnet.override { buildClient = false; };
-
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../by-name/dw/dwarf-fortress { });
 
   inherit (dwarf-fortress-packages) dwarf-fortress-full dwarf-therapist;
@@ -9187,22 +8968,16 @@ with pkgs;
     experimental = true;
   };
 
-  factorio-headless = factorio.override { releaseType = "headless"; };
-
   factorio-headless-experimental = factorio.override {
     releaseType = "headless";
     experimental = true;
   };
 
-  factorio-demo = factorio.override { releaseType = "demo"; };
-
   factorio-demo-experimental = factorio.override {
     releaseType = "demo";
     experimental = true;
   };
 
-  factorio-space-age = factorio.override { releaseType = "expansion"; };
-
   factorio-space-age-experimental = factorio.override {
     releaseType = "expansion";
     experimental = true;
@@ -9261,9 +9036,6 @@ with pkgs;
 
   minecraftServers = callPackage ../by-name/mi/minecraft-server/versions.nix { };
 
-  luanti-client = luanti.override { buildServer = false; };
-  luanti-server = luanti.override { buildClient = false; };
-
   blightmud-tts = callPackage ../by-name/bl/blightmud/package.nix { withTTS = true; };
 
   openraPackages_2019 = import ../by-name/op/openra_2019 {
@@ -9275,8 +9047,6 @@ with pkgs;
 
   papermcServers = callPackage ../by-name/pa/papermc/versions.nix { };
 
-  pokerth-server = pokerth.override { target = "server"; };
-
   quake3wrapper = callPackage ../by-name/qu/quake3arena/wrapper.nix { };
 
   inherit (callPackage ../by-name/sc/scummvm/games.nix { })
@@ -9315,8 +9085,6 @@ with pkgs;
 
   protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
-  teeworlds-server = teeworlds.override { buildClient = false; };
-
   ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
 
   # To ensure vdrift's code is built on hydra
@@ -9444,29 +9212,19 @@ with pkgs;
 
   deep-translator = with python3Packages; toPythonApplication deep-translator;
 
-  nest-mpi = nest.override { withMpi = true; };
-
-  neuron-mpi = neuron.override { useMpi = true; };
-
   neuron-full = neuron-mpi.override {
     useCore = true;
     useRx3d = true;
   };
 
-  raxml-mpi = raxml.override { useMpi = true; };
-
   ### SCIENCE/MACHINE LEARNING
 
   streamlit = with python3Packages; toPythonApplication streamlit;
 
   ### SCIENCE/MATH
 
-  blas-ilp64 = blas.override { isILP64 = true; };
-
   globalarrays-ilp64 = globalarrays.override { blas = blas-ilp64; };
 
-  lapack-ilp64 = lapack.override { isILP64 = true; };
-
   liblapack = lapack-reference;
 
   notus-scanner = with python3Packages; toPythonApplication notus-scanner;
@@ -9477,7 +9235,6 @@ with pkgs;
 
   # A version of OpenBLAS using 32-bit integers on all platforms for compatibility with
   # standard BLAS and LAPACK.
-  openblasCompat = openblas.override { blas64 = false; };
 
   magma-cuda = magma.override {
     cudaSupport = true;
@@ -9506,17 +9263,11 @@ with pkgs;
     cudaSupport = true;
   };
 
-  p4est-sc-dbg = p4est-sc.override { debug = true; };
-
-  p4est-dbg = p4est.override { debug = true; };
-
   scalapack-ilp64 = scalapack.override {
     blas = blas-ilp64;
     lapack = lapack-ilp64;
   };
 
-  trilinos-mpi = trilinos.override { withMPI = true; };
-
   wolfram-for-jupyter-kernel = callPackage ../applications/editors/jupyter-kernels/wolfram { };
 
   ### SCIENCE/MOLECULAR-DYNAMICS
@@ -9637,10 +9388,6 @@ with pkgs;
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
 
-  eprover-ho = eprover.override { enableHO = true; };
-
-  giac-with-xcas = giac.override { enableGUI = true; };
-
   glucose-syrup = glucose.override {
     enableUnfree = true;
   };
@@ -9705,8 +9452,6 @@ with pkgs;
 
   ### SCIENCE / MISC
 
-  boinc-headless = boinc.override { headless = true; };
-
   faissWithCuda = faiss.override {
     cudaSupport = true;
   };
@@ -9762,12 +9507,8 @@ with pkgs;
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
 
-  hplipWithPlugin = hplip.override { withPlugin = true; };
-
   hjson = with python3Packages; toPythonApplication hjson;
 
-  libjack2 = jack2.override { prefix = "lib"; };
-
   jack_autoconnect = jack-autoconnect;
 
   j2lint = with python3Packages; toPythonApplication j2lint;
@@ -9936,7 +9677,6 @@ with pkgs;
   nix-diff = haskell.lib.compose.justStaticExecutables haskellPackages.nix-diff;
 
   nix-info = callPackage ../tools/nix/info { };
-  nix-info-tested = nix-info.override { doCheck = true; };
 
   nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
 
@@ -9974,8 +9714,6 @@ with pkgs;
     }
   );
 
-  pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
-
   philipstv = with python3Packages; toPythonApplication philipstv;
 
   pyupgrade = with python3Packages; toPythonApplication pyupgrade;
@@ -10020,8 +9758,6 @@ with pkgs;
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
 
   vaultwarden-sqlite = vaultwarden;
-  vaultwarden-mysql = vaultwarden.override { dbBackend = "mysql"; };
-  vaultwarden-postgresql = vaultwarden.override { dbBackend = "postgresql"; };
   vaultwarden-webvault = vaultwarden.webvault;
 
   vimUtils = callPackage ../applications/editors/vim/plugins/utils/vim-utils.nix { };
