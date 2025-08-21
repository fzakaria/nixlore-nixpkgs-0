From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 19:37:16 +0000
Message-ID: <435514.rc2291964261@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291403627@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291403627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291964261
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16006,9 +16006,7 @@ with pkgs;
>  
>    xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
>  
> -  newlib = callPackage ../development/misc/newlib { };
> -
> -  newlib-nano = callPackage ../development/misc/newlib {
> +  newlib-nano = newlib.override {

I do consider them packages since they're part of the import surface of Nixpkgs, and they're a derivation (not function, list, string, path, or non-derivation attrset.)

See for instance:
- [`_64gram`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/_6/_64gram/package.nix)
- [`ayugram-desktop`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ay/ayugram-desktop/package.nix)
- [`bigquery-emulator`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/bi/bigquery-emulator/package.nix)
- [`bossa-arduino`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/bo/bossa-arduino/package.nix)
- [`btcpayserver-altcoins`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/bt/btcpayserver-altcoins/package.nix)
- [`cargo-tauri_1`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ca/cargo-tauri_1/package.nix)
- [`cef-binary`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ce/cef-binary/package.nix)
- [`clash-meta`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/cl/clash-meta/package.nix)
- [`darkly-qt5`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/da/darkly-qt5/package.nix)
- [`fastfetchMinimal`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fa/fastfetchMinimal/package.nix)
- [`fcitx5-mozc-ut`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fc/fcitx5-mozc-ut/package.nix)
- [`firezone-server-api`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fi/firezone-server-api/package.nix)
- [`firezone-server-domain`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fi/firezone-server-domain/package.nix)
- [`firezone-server-web`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fi/firezone-server-web/package.nix)
- [`fishMinimal`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fi/fishMinimal/package.nix)
- [`fontforge-gtk`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/fo/fontforge-gtk/package.nix)
- [`ghostscriptX`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/gh/ghostscriptX/package.nix)
- [`ghostscript_headless`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/gh/ghostscript_headless/package.nix)
- [`glibtool`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/gl/glibtool/package.nix)
- [`gnu-efi_3`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/gn/gnu-efi_3/package.nix)
- [`gnuradioMinimal`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/gn/gnuradioMinimal/package.nix)
- [`heimdall-gui`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/he/heimdall-gui/package.nix)
- [`indi-full`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/in/indi-full/package.nix)
- [`indi-full-nonfree`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/in/indi-full-nonfree/package.nix)
- [`ioq3-scion`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/io/ioq3-scion/package.nix)
- [`jalv-qt`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ja/jalv-qt/package.nix)
- [`jtdx`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/jt/jtdx/package.nix)
- [`kid3-cli`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ki/kid3-cli/package.nix)
- [`kid3-kde`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ki/kid3-kde/package.nix)
- [`kid3-qt`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ki/kid3-qt/package.nix)
- [`krunker`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/kr/krunker/package.nix)
- [`kubectl`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ku/kubectl/package.nix)
- [`libcava`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/li/libcava/package.nix)
- [`libcollectdclient`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/li/libcollectdclient/package.nix)
- [`libfprint-tod`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/li/libfprint-tod/package.nix)
- [`libtinfo`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/li/libtinfo/package.nix)
- [`libwacom-surface`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/li/libwacom-surface/package.nix)
- [`llama-cpp-vulkan`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ll/llama-cpp-vulkan/package.nix)
- [`materia-theme-transparent`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ma/materia-theme-transparent/package.nix)
- [`materialgram`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ma/materialgram/package.nix)
- [`mattermostLatest`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ma/mattermostLatest/package.nix)
- [`mercurial`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/me/mercurial/package.nix)
- [`mozc-ut`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/mo/mozc-ut/package.nix)
- [`mpd-small`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/mp/mpd-small/package.nix)
- [`netbird-management`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ne/netbird-management/package.nix)
- [`netbird-relay`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ne/netbird-relay/package.nix)
- [`netbird-signal`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ne/netbird-signal/package.nix)
- [`netbird-ui`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ne/netbird-ui/package.nix)
- [`netbird-upload`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ne/netbird-upload/package.nix)
- [`nim-unwrapped-1_0`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ni/nim-unwrapped-1_0/package.nix)
- [`nixfmt-tree`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ni/nixfmt-tree/package.nix)
- [`nixpkgs-reviewFull`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix)
- [`ostree-full`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/os/ostree-full/package.nix)
- [`OVMF-cloud-hypervisor`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix)
- [`picom-pijulius`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/pi/picom-pijulius/package.nix)
- [`prometheus-ebpf-exporter`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix)
- [`promtail`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/pr/promtail/package.nix)
- [`punes-qt6`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/pu/punes-qt6/package.nix)
- [`racket`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ra/racket/package.nix)
- [`renode-unstable`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/re/renode-unstable/package.nix)
- [`renode-unstable-bin`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/re/renode-unstable-bin/package.nix)
- [`sageWithDoc`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/sa/sageWithDoc/package.nix)
- [`sasquatch-v4be`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/sa/sasquatch-v4be/package.nix)
- [`serious-sam-classic-vulkan`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix)
- [`snes9x-gtk`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/sn/snes9x-gtk/package.nix)
- [`sonar-scanner-cli-minimal`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix)
- [`swayfx`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/sw/swayfx/package.nix)
- [`teleport_16`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/te/teleport_16/package.nix)
- [`tpm2-pkcs11-esapi`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/tp/tpm2-pkcs11-esapi/package.nix)
- [`tpm2-pkcs11-fapi`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/tp/tpm2-pkcs11-fapi/package.nix)
- [`u-root-cmds`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/u-/u-root-cmds/package.nix)
- [`unrar_6`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/un/unrar_6/package.nix)
- [`upbound-main`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/up/upbound-main/package.nix)
- [`wsjtz`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/ws/wsjtz/package.nix)
- [`xmrig-mo`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/xm/xmrig-mo/package.nix)
- [`xpraWithNvenc`](https://github.com/NixOS/nixpkgs/blob/90d681271b55021c958e56e547b12a0361ebee91/pkgs/by-name/xp/xpraWithNvenc/package.nix)
