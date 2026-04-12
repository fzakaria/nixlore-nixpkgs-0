From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spoutwire: init at 0.4.5
Date: Sun, 12 Apr 2026 15:34:32 +0000
Message-ID: <509289.patch.cd0ddbfd2eb0@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289/commits/cd0ddbfd2eb07ed554df18a75efc949f5471814f
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoutwire/0001-mesa.patch     |  33 ++++
 .../sp/spoutwire/0002-spoutwire-path.patch    |  13 ++
 .../sp/spoutwire/0003-spoutwire-usage.patch   |  18 ++
 .../sp/spoutwire/0004-tools-package.patch     |  13 ++
 pkgs/by-name/sp/spoutwire/0005-rename.patch   | 154 ++++++++++++++++++
 pkgs/by-name/sp/spoutwire/package.nix         | 115 +++++++++++++
 6 files changed, 346 insertions(+)
 create mode 100644 pkgs/by-name/sp/spoutwire/0001-mesa.patch
 create mode 100644 pkgs/by-name/sp/spoutwire/0002-spoutwire-path.patch
 create mode 100644 pkgs/by-name/sp/spoutwire/0003-spoutwire-usage.patch
 create mode 100644 pkgs/by-name/sp/spoutwire/0004-tools-package.patch
 create mode 100644 pkgs/by-name/sp/spoutwire/0005-rename.patch
 create mode 100644 pkgs/by-name/sp/spoutwire/package.nix

diff --git a/pkgs/by-name/sp/spoutwire/0001-mesa.patch b/pkgs/by-name/sp/spoutwire/0001-mesa.patch
new file mode 100644
index 000000000000..490ff2a93718
--- /dev/null
+++ b/pkgs/by-name/sp/spoutwire/0001-mesa.patch
@@ -0,0 +1,33 @@
+diff --git a/misc/spout2pw.sh b/misc/spout2pw.sh
+index 70e1b99..26b5c71 100755
+--- a/misc/spout2pw.sh
++++ b/misc/spout2pw.sh
+@@ -96,6 +96,7 @@ check_pipewire() {
+ 
+ find_gbm_backends() {
+     gbm_backend_paths="
++        @MESA_PATH@/lib
+         /usr/lib/x86_64-linux-gnu/GL/lib
+         /usr/lib/x86_64-linux-gnu
+         /usr/lib64
+@@ -224,8 +225,7 @@ setup_umu() {
+     done
+ 
+     if [ "$UMU_NO_RUNTIME" != 1 ]; then
+-        steamrt_checkpath
+-        gbm_steamrt_workaround "$runtimepath"
++        export GBM_BACKENDS_PATH="$gbm_backends"
+     fi
+ 
+     if [ -n "$WINEPREFIX" ]; then
+@@ -281,9 +281,7 @@ setup_steam() {
+     fi
+ 
+     if [[ ! "$1" == */proton ]] && [ "$steam_runtime" = 1 ]; then
+-        runtimepath="$(echo "$STEAM_COMPAT_TOOL_PATHS" | cut -d: -f2)"
+-        steamrt_checkpath
+-        gbm_steamrt_workaround "$runtimepath"
++        export GBM_BACKENDS_PATH="$gbm_backends"
+     fi
+ 
+     log "Steam Proton launch command: ${launch_cmd[@]}"
diff --git a/pkgs/by-name/sp/spoutwire/0002-spoutwire-path.patch b/pkgs/by-name/sp/spoutwire/0002-spoutwire-path.patch
new file mode 100644
index 000000000000..0601e34a8b96
--- /dev/null
+++ b/pkgs/by-name/sp/spoutwire/0002-spoutwire-path.patch
@@ -0,0 +1,13 @@
+diff --git a/misc/spout2pw.sh b/misc/spout2pw.sh
+index 0737cc7..26b5c71 100755
+--- a/misc/spout2pw.sh
++++ b/misc/spout2pw.sh
+@@ -1,7 +1,7 @@
+ #!/usr/bin/env bash
+ set -E
+ 
+-spout2pw="$(dirname "$(realpath "$0")")"
++spout2pw="@SPOUTWIRE_PATH@/share/spoutwire"
+ 
+ setup_logging() {
+     zenity=
diff --git a/pkgs/by-name/sp/spoutwire/0003-spoutwire-usage.patch b/pkgs/by-name/sp/spoutwire/0003-spoutwire-usage.patch
new file mode 100644
index 000000000000..4864be59f16f
--- /dev/null
+++ b/pkgs/by-name/sp/spoutwire/0003-spoutwire-usage.patch
@@ -0,0 +1,18 @@
+diff --git a/misc/spout2pw.sh b/misc/spout2pw.sh
+index 26b5c71..eec68bd 100755
+--- a/misc/spout2pw.sh
++++ b/misc/spout2pw.sh
+@@ -304,11 +304,11 @@ usage() {
+     show_info \
+ "Usage:
+ 
+-   $0 umu-run app.exe
++   spoutwire umu-run app.exe
+ 
+ or set the Steam launch flags to:
+ 
+-   $(realpath "$0") %command%"
++   spoutwire %command%"
+ }
+ 
+ validate_paths() {
diff --git a/pkgs/by-name/sp/spoutwire/0004-tools-package.patch b/pkgs/by-name/sp/spoutwire/0004-tools-package.patch
new file mode 100644
index 000000000000..8afac1c32299
--- /dev/null
+++ b/pkgs/by-name/sp/spoutwire/0004-tools-package.patch
@@ -0,0 +1,13 @@
+diff --git a/tools/package.sh b/tools/package.sh
+index 5126089..d80119e 100644
+--- a/tools/package.sh
++++ b/tools/package.sh
+@@ -1,7 +1,7 @@
+ #!/bin/bash
+ set -e
+ 
+-PKGDIR="${MESON_BUILD_ROOT}/pkg"
++PKGDIR="$out/share/spoutwire"
+ 
+ mkdir -p "$PKGDIR"
+ cd "$PKGDIR"
diff --git a/pkgs/by-name/sp/spoutwire/0005-rename.patch b/pkgs/by-name/sp/spoutwire/0005-rename.patch
new file mode 100644
index 000000000000..ecf1827e7ea7
--- /dev/null
+++ b/pkgs/by-name/sp/spoutwire/0005-rename.patch
@@ -0,0 +1,154 @@
+diff --git a/misc/spout2pw.sh b/misc/spout2pw.sh
+index a5bc25e..cd42738 100755
+--- a/misc/spout2pw.sh
++++ b/misc/spout2pw.sh
+@@ -12,50 +12,50 @@ setup_logging() {
+     fi
+     if [ -n "$zenity" ] && [ -e "$zenity" ]; then
+         show_info() {
+-            echo -e "** Spout2PW info: $*"
++            echo -e "** spoutwire info: $*"
+             [ "$quiet" == 1 ] && return
+-            $zenity --width=600 --title="Spout2PW" --info --text="$*" || true
++            $zenity --width=600 --title="spoutwire" --info --text="$*" || true
+         }
+         show_warning() {
+-            echo -e "** Spout2PW warning: $*"
++            echo -e "** spoutwire warning: $*"
+             [ "$quiet" == 1 ] && return
+-            $zenity --width=600 --title="Spout2PW warning" --warning --text="$*" || true
++            $zenity --width=600 --title="spoutwire warning" --warning --text="$*" || true
+         }
+         show_error() {
+-            echo -e "** Spout2PW error: $*"
++            echo -e "** spoutwire error: $*"
+             [ "$quiet" == 1 ] && return
+-            $zenity --width=600 --title="Spout2PW error" --error --text="$*" || true
++            $zenity --width=600 --title="spoutwire error" --error --text="$*" || true
+         }
+     elif [ -n "$kdialog" ] && [ -e "$kdialog" ]; then
+         show_info() {
+-            echo -e "** Spout2PW info: $*"
++            echo -e "** spoutwire info: $*"
+             [ "$quiet" == 1 ] && return
+-            $kdialog --title="Spout2PW" --msgbox "$*" || true
++            $kdialog --title="spoutwire" --msgbox "$*" || true
+         }
+         show_warning() {
+-            echo -e "** Spout2PW warning: $*"
++            echo -e "** spoutwire warning: $*"
+             [ "$quiet" == 1 ] && return
+-            $kdialog --title="Spout2PW warning" --sorry "$*" || true
++            $kdialog --title="spoutwire warning" --sorry "$*" || true
+         }
+         show_error() {
+-            echo -e "** Spout2PW error: $*"
++            echo -e "** spoutwire error: $*"
+             [ "$quiet" == 1 ] && return
+-            $kdialog --title="Spout2PW error" --sorry "$*" || true
++            $kdialog --title="spoutwire error" --sorry "$*" || true
+         }
+     else
+         show_info() {
+-            echo -e "** Spout2PW info: $*"
++            echo -e "** spoutwire info: $*"
+         }
+         show_warning() {
+-            echo -e "** Spout2PW warning: $*"
++            echo -e "** spoutwire warning: $*"
+         }
+         show_error() {
+-            echo -e "** Spout2PW error: $*"
++            echo -e "** spoutwire error: $*"
+         }
+     fi
+ 
+     log() {
+-        echo "Spout2PW(debug): $*"
++        echo "spoutwire(debug): $*"
+     }
+ 
+     fatal() {
+@@ -199,8 +199,8 @@ steamrt_checkpath() {
+     done
+ 
+     fatal \
+-"Spout2PW is installed at $spout2pw. This is incompatible with Steam Runtime.
+-Please move Spout2PW such that the full path starts with one of the following directories:
++"spoutwire is installed at $spout2pw. This is incompatible with Steam Runtime.
++Please move spoutwire such that the full path starts with one of the following directories:
+ 
+ $dirs
+ "
+@@ -302,7 +302,7 @@ setup_steam() {
+         if [ ! -z "$STEAM_COMPAT_INSTALL_PATH" ]; then
+             export SPOUT2PW_INSTANCE="$(basename "$STEAM_COMPAT_INSTALL_PATH")"
+         elif [ ! -z "$STEAM_COMPAT_APP_ID" ]; then
+-            export SPOUT2PW_INSTANCE="Spout2PW-$STEAM_COMPAT_APP_ID"
++            export SPOUT2PW_INSTANCE="spoutwire-$STEAM_COMPAT_APP_ID"
+         fi
+     fi
+ }
+@@ -369,7 +369,7 @@ check_spout2pw_install() {
+         return 0
+     }
+ 
+-    log "Checking for spout2pw files"
++    log "Checking for spoutwire files"
+ 
+     # Check spout2pw.exe is present and is a real executable (not a Wine stub)
+     check_file "$spout2pw/spout2pw-dlls/x86_64-windows/spout2pw.exe" "$system32/spout2pw.exe" || return 1
+@@ -390,11 +390,11 @@ check_spout2pw_install() {
+ 
+ prepare_prefix() {
+     if check_spout2pw_install; then
+-        log "Spout2PW install is up-to-date"
++        log "spoutwire install is up-to-date"
+         return
+     fi
+ 
+-    show_info "Installing/updating Spout2PW into Wine prefix..."
++    show_info "Installing/updating spoutwire into Wine prefix..."
+ 
+     # Delete spurious syswow64 copies
+     for file in $spout2pw_builtindlls; do
+@@ -448,7 +448,7 @@ prepare_prefix() {
+ 
+ prepare_proton() {
+     if ! grep -q 'WINEDLLPATH.*in os.environ' "$protonpath/proton"; then
+-        fatal "This Proton version is too old to work with Spout2PW.\n\nSpout2PW requires a recent Proton 10 or Proton 11 build from here: \033]8;;URL\033\\https://github.com/tasokait/proton-ge-spout2pw-fixes\033]8;;\033\\"
++        fatal "This Proton version is too old to work with spoutwire.\n\spoutwire requires a recent Proton 10 or Proton 11 build from here: \033]8;;URL\033\\https://github.com/tasokait/proton-ge-spout2pw-fixes\033]8;;\033\\"
+     fi
+ 
+     declare -g version="$(grep "^;; Version:" "$protonpath/files/share/wine/wine.inf" | cut -d: -f2 | sed -e 's/^ *//' -e 's/ *$//')"
+@@ -461,7 +461,7 @@ prepare_proton() {
+         "Wine 11."*)
+         ;;
+         *)
+-            fatal "Unsupported Wine/Proton version: $version.\n\nSpout2PW currently requires Proton 10/11."
++            fatal "Unsupported Wine/Proton version: $version.\n\spoutwire currently requires Proton 10/11."
+         ;;
+     esac
+ 
+@@ -489,7 +489,7 @@ main() {
+ 
+     setup_logging
+ 
+-    log "Spout2PW install path: $spout2pw"
++    log "spoutwire install path: $spout2pw"
+ 
+     enable_debug=0
+     while [ "$#" -ge 1 ]; do
+@@ -532,10 +532,10 @@ main() {
+             exit 1
+         ;;
+         *)
+-            fatal "Unknown command: $verb. spout2pw only supports Steam/Proton and umu-run."
++            fatal "Unknown command: $verb. spoutwire only supports Steam/Proton and umu-run."
+     esac
+ 
+-    log "App name: ${SPOUT2PW_APPNAME:-Spout2PW}"
++    log "App name: ${SPOUT2PW_APPNAME:-spoutwire}"
+     log "Instance name: $SPOUT2PW_INSTANCE"
+ 
+     validate_paths
diff --git a/pkgs/by-name/sp/spoutwire/package.nix b/pkgs/by-name/sp/spoutwire/package.nix
new file mode 100644
index 000000000000..9ad38f3a06ef
--- /dev/null
+++ b/pkgs/by-name/sp/spoutwire/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  cmake,
+  pkgsCross,
+  wineWow64Packages,
+  mesa,
+  pkg-config,
+  libgbm,
+  libdrm,
+  vulkan-loader,
+  vulkan-headers,
+  pipewire,
+  zenity,
+  makeWrapper,
+}:
+let
+  # Using the same approach as the `dxvk` package.
+  # See https://github.com/NixOS/nixpkgs/commit/844be6467bca9884feb299d85016abecfae6d990
+  # The win32 thread model is used, because windows_link_args uses `--specs`
+  # and otherwise the linker argument `-lmcfgthread` set by nixpkgs gets lost
+  useWin32ThreadModel =
+    pkgs:
+    pkgs.appendOverlays [
+      (final: prev: { threads = null; })
+    ];
+  pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingw-msvcrt-x86_64;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spoutwire";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    owner = "tasokait";
+    repo = "spout2pw";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-jgKvH8yLoib897n7epzzCBcNLenVaQOwY7Fn5X1hz9U=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    vulkan-headers
+    libgbm
+    libdrm
+    vulkan-loader
+    pipewire
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    makeWrapper
+    pkg-config
+    wineWow64Packages.stable
+    pkgsMingwW64.stdenv.cc
+  ];
+
+  patches = [
+    ./0001-mesa.patch
+    ./0002-spoutwire-path.patch
+    ./0003-spoutwire-usage.patch
+    ./0004-tools-package.patch
+    ./0005-rename.patch
+    # TODO: when updating to the next version use the upstream umu-wineserver patch
+  ];
+
+  postPatch = ''
+    chmod +x tools/package.sh
+    patchShebangs --build tools
+  '';
+
+  mesonFlags = [
+    "--cross-file=${finalAttrs.src}/misc/x86_64-w64-mingw32.txt"
+    (lib.mesonBool "libpipewire_static" false)
+    # linux libraries need to be in build.pkg_config_path
+    (lib.mesonOption "build.pkg_config_path" (
+      lib.makeSearchPathOutput "dev" "lib/pkgconfig" finalAttrs.buildInputs
+    ))
+  ];
+
+  runtimeInputs = [
+    zenity
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper $out/share/spoutwire/spout2pw.sh $out/bin/spoutwire \
+      --argv0 spoutwire \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/share/spoutwire/spout2pw.sh \
+      --replace-fail '@MESA_PATH@' ${mesa} \
+      --replace-fail '@SPOUTWIRE_PATH@' "$out"
+  '';
+
+  meta = {
+    description = "Spout2 to PipeWire video bridge";
+    homepage = "https://github.com/tasokait/spout2pw";
+    mainProgram = "spoutwire";
+    maintainers = with lib.maintainers; [
+      liquidnya
+    ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.linux;
+  };
+})
