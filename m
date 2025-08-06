From: "Svecco" <chenrui@sve.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_=E5=92=8C=E8=85=BE=E8=AE=AFSDK=E5=81=9A=E4=B8=80?= =?utf-8?q?=E6=A1=8C=E5=8E=BB=E3=80=82=E4=B8=8D=E6=83=B3=E5=A4=9A=E8=AF=B4?= =?utf-8?q?=E4=BB=80=E4=B9=88=E3=80=82?=
Date: Wed, 06 Aug 2025 06:47:32 +0000
Message-ID: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371/commits/1d7eb31f9c3fc5898bf1951029f8e61e69fefa4c
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

惊为天人。
---
 maintainers/maintainer-list.nix      |   6 +
 pkgs/by-name/di/dingtalk/darwin.nix  |  44 +++++++
 pkgs/by-name/di/dingtalk/linux.nix   | 172 +++++++++++++++++++++++++++
 pkgs/by-name/di/dingtalk/package.nix |  38 ++++++
 pkgs/by-name/di/dingtalk/sources.nix |  34 ++++++
 pkgs/by-name/di/dingtalk/update.sh   | 121 +++++++++++++++++++
 6 files changed, 415 insertions(+)
 create mode 100644 pkgs/by-name/di/dingtalk/darwin.nix
 create mode 100644 pkgs/by-name/di/dingtalk/linux.nix
 create mode 100644 pkgs/by-name/di/dingtalk/package.nix
 create mode 100644 pkgs/by-name/di/dingtalk/sources.nix
 create mode 100644 pkgs/by-name/di/dingtalk/update.sh

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 00a6c1661cfe..4c6116f1c572 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25778,6 +25778,12 @@
     githubId = 144952;
     name = "Suvash Thapaliya";
   };
+  svecco = {
+    email = "chenrui@sve.moe";
+    github = "Svecco";
+    githubId = 246923954;
+    name = "Svecco";
+  };
   sveitser = {
     email = "sveitser@gmail.com";
     github = "sveitser";
diff --git a/pkgs/by-name/di/dingtalk/darwin.nix b/pkgs/by-name/di/dingtalk/darwin.nix
new file mode 100644
index 000000000000..3ffb3e52712f
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk/darwin.nix
@@ -0,0 +1,44 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+  stdenvNoCC,
+  undmg,
+  unzip,
+  lib,
+  xar,
+  cpio,
+  gzip,
+  pbzx,
+  xarMinimal,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    cpio
+    pbzx
+    undmg
+    xarMinimal
+  ];
+  postUnpack = ''
+    xar -x -f DingTalkInstaller.pkg
+    pbzx -n ./DingTalk.pkg/Payload | cpio -i
+  '';
+  sourceRoot = ".";
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r ./Applications/DingTalk.app $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+}
diff --git a/pkgs/by-name/di/dingtalk/linux.nix b/pkgs/by-name/di/dingtalk/linux.nix
new file mode 100644
index 000000000000..3ffd426f6d13
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk/linux.nix
@@ -0,0 +1,172 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+  stdenv,
+  autoPatchelfHook,
+  makeWrapper,
+  qt5,
+  dpkg,
+  copyDesktopItems,
+  makeDesktopItem,
+  lib,
+  alsa-lib,
+  apr,
+  aprutil,
+  at-spi2-atk,
+  at-spi2-core,
+  cups,
+  gtk3,
+  libpulseaudio,
+  libgbm,
+  nspr,
+  nss,
+  glib,
+  gdk-pixbuf,
+  freetype,
+  fontconfig,
+  libdrm,
+  libxkbcommon,
+  libGLU,
+  libglvnd,
+  udev,
+  libuuid,
+  libappindicator-gtk3,
+  libdbusmenu-gtk3,
+  libXt,
+  libXmu,
+  pango,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxinerama,
+  libxrandr,
+  libxrender,
+  libxscrnsaver,
+  libxtst,
+}:
+
+let
+  libraries = [
+    alsa-lib
+    apr
+    aprutil
+    at-spi2-atk
+    at-spi2-core
+    cups
+    gtk3
+    libpulseaudio
+    libgbm
+    nspr
+    nss
+    qt5.qtbase
+    qt5.qtmultimedia
+    qt5.qtsvg
+    qt5.qtx11extras
+    libx11
+    libxcb
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxinerama
+    libxrandr
+    libxrender
+    libxscrnsaver
+    libxtst
+    glib
+    gdk-pixbuf
+    freetype
+    fontconfig
+    libdrm
+    libxkbcommon
+    libGLU
+    libglvnd
+    udev
+    libuuid
+    libappindicator-gtk3
+    libdbusmenu-gtk3
+    libXt
+    libXmu
+    pango
+  ];
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    qt5.wrapQtAppsHook
+    copyDesktopItems
+    dpkg
+  ];
+
+  buildInputs = libraries;
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/libexec/dingtalk
+
+    mv opt/apps/com.alibabainc.dingtalk/files/version $out/libexec/dingtalk/version
+
+    mv opt/apps/com.alibabainc.dingtalk/files/*-Release.*/* $out/libexec/dingtalk/
+
+    rm -f $out/libexec/dingtalk/{*.a,*.la,*.prl,dingtalk_crash_report,dingtalk_updater,libapr*,libcurl.so.*}
+    rm -f $out/libexec/dingtalk/{libdouble-conversion.so.*,libEGL*,libfontconfig*,libfreetype*,libfribidi*,libgdk*}
+    rm -f $out/libexec/dingtalk/{libGLES*,libgtk-x11-2.0.so.*,libharfbuzz*,libicu*,libidn2*,libjpeg*,libm.so.*,libnghttp2*}
+    rm -f $out/libexec/dingtalk/{libpango-1.0.*,libpangocairo-1.0.*,libpangoft2-1.0.*,libpcre2*,libpng*,libpsl*,libQt5*,libssh2*}
+    rm -f $out/libexec/dingtalk/{libstdc++.so.6,libstdc++*,libunistring*,libvk*,libvulkan*,libxcb*,libz*,libgbm*,libharfbuzz*}
+    rm -rf $out/libexec/dingtalk/{engines-1_1,imageformats,platform*,swiftshader,xcbglintegrations}
+    rm -rf $out/libexec/dingtalk/Resources/{i18n/tool/*.exe,qss/mac}
+
+    makeWrapper $out/libexec/dingtalk/com.alibabainc.dingtalk $out/bin/dingtalk \
+      "''${qtWrapperArgs[@]}" \
+      --chdir $out/libexec/dingtalk \
+      --unset WAYLAND_DISPLAY \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
+
+    install -Dm644 $out/libexec/dingtalk/Resources/image/common/about/logo.png $out/share/icons/hicolor/512x512/apps/dingtalk.png
+
+    runHook postInstall
+  '';
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libgdkglext-x11-1.0.so.0"
+    "libpangox-1.0.so.0"
+    "libgtk-x11-2.0.so.0"
+    "libgdk-x11-2.0.so.0"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dingtalk";
+      desktopName = "Dingtalk";
+      genericName = "Enterprise Communication Tool";
+      categories = [ "Chat" ];
+      exec = "dingtalk %u";
+      icon = "dingtalk";
+      keywords = [ "dingtalk" ];
+      mimeTypes = [ "x-scheme-handler/dingtalk" ];
+      extraConfig = {
+        "Name[zh_CN]" = "钉钉";
+        "Name[zh_TW]" = "釘釘";
+      };
+    })
+  ];
+  passthru.updateScript = ./update.sh;
+}
diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
new file mode 100644
index 000000000000..381378fb02e6
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk/package.nix
@@ -0,0 +1,38 @@
+{
+  callPackage,
+  fetchurl,
+  lib,
+  stdenv,
+  stdenvNoCC,
+}:
+
+let
+  sources = import ./sources.nix { inherit fetchurl; };
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  pname = "dingtalk";
+  inherit (source) version src;
+in
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit pname;
+  inherit (source) version src;
+
+  meta = {
+    description = "Enterprise-level communication platform developed by Alibaba";
+    homepage = "https://www.dingtalk.com";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      svecco
+      prince213
+    ];
+    mainProgram = "dingtalk";
+  };
+}
diff --git a/pkgs/by-name/di/dingtalk/sources.nix b/pkgs/by-name/di/dingtalk/sources.nix
new file mode 100644
index 000000000000..724c1987bb5c
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk/sources.nix
@@ -0,0 +1,34 @@
+# Generated by ./update.sh - do not update manually.
+# Last updated: 2026-02-23
+
+{ fetchurl }:
+{
+  aarch64-darwin = {
+    version = "8.2.10";
+    src = fetchurl {
+      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/mac_dmg/Release/DingTalk_v8.2.10-Installer_52852687_arm64.dmg";
+      hash = "sha256-LcpK9d48w91nEGkGOtVwyPjUoHCZauxJ1RdF/z+TMZM=";
+    };
+  };
+  x86_64-darwin = {
+    version = "8.2.10";
+    src = fetchurl {
+      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/mac_dmg/Release/DingTalk_v8.2.10-Installer_52852687_universal.dmg";
+      hash = "sha256-ptPZdrIbtWrx0D+cTcbDIqRhRuuYXoBofczPQxdCweg=";
+    };
+  };
+  aarch64-linux = {
+    version = "8.1.0.6021101";
+    src = fetchurl {
+      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/xc_dingtalk_update/linux_deb/Release/com.alibabainc.dingtalk_8.1.0.6021101_arm64.deb";
+      hash = "sha256-SEKPcpWGmBWQDDQYZ7u9J5sOsXI2QofdeLshzt+0me8=";
+    };
+  };
+  x86_64-linux = {
+    version = "8.1.0.6021101";
+    src = fetchurl {
+      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/xc_dingtalk_update/linux_deb/Release/com.alibabainc.dingtalk_8.1.0.6021101_amd64.deb";
+      hash = "sha256-7EkvEv6r7ONHAupH48/BoWSuLo2r3umwXnSjpeTeIdU=";
+    };
+  };
+}
diff --git a/pkgs/by-name/di/dingtalk/update.sh b/pkgs/by-name/di/dingtalk/update.sh
new file mode 100644
index 000000000000..b1612694b0c5
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk/update.sh
@@ -0,0 +1,121 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch gnugrep
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+get_actual_url() {
+    curl -sL -o /dev/null -w "%{url_effective}" \
+         -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36" \
+         "$1"
+}
+
+LINUX_AARCH64_URL="https://www.dingtalk.com/win/d/qd=linux_arm64"
+LINUX_AARCH64_ACTUAL_URL=$(get_actual_url "$LINUX_AARCH64_URL")
+
+LINUX_X86_64_URL="https://www.dingtalk.com/win/d/qd=linux_amd64"
+LINUX_X86_64_ACTUAL_URL=$(get_actual_url "$LINUX_X86_64_URL")
+
+DARWIN_AARCH64_URL="https://www.dingtalk.com/mac/d/qd=mac-arm64"
+DARWIN_AARCH64_ACTUAL_URL=$(get_actual_url "$DARWIN_AARCH64_URL")
+
+DARWIN_X86_64_URL="https://www.dingtalk.com/mac/d/"
+DARWIN_X86_64_ACTUAL_URL=$(get_actual_url "$DARWIN_X86_64_URL")
+
+echo "=== DEBUG: Actual download URLs ==="
+echo "Linux aarch64: $LINUX_AARCH64_ACTUAL_URL"
+echo "Linux x86_64:  $LINUX_X86_64_ACTUAL_URL"
+echo "Darwin arm64:  $DARWIN_AARCH64_ACTUAL_URL"
+echo "Darwin x86_64: $DARWIN_X86_64_ACTUAL_URL"
+echo "==================================="
+
+extract_version() {
+    local url="$1"
+    local filename=$(basename "$url" | tr '[:upper:]' '[:lower:]' | sed 's/%20/ /g')
+
+    # Darwin format: DingTalk_v8.2.0-Installer_51832624_arm64.dmg
+    if [[ "$filename" =~ dingtalk_v([0-9]+\.[0-9]+\.[0-9]+)-installer_([0-9]+) ]]; then
+        echo "${BASH_REMATCH[1]}"
+        return
+    fi
+
+    # Linux format: com.alibabainc.dingtalk_7.8.15.5102301_arm64.deb
+    if [[ "$filename" =~ com\.alibabainc\.dingtalk_([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+) ]]; then
+        echo "${BASH_REMATCH[1]}"
+        return
+    fi
+
+    # Fallback patterns
+    if [[ "$filename" =~ ([0-9]+\.[0-9]+\.[0-9]+(\.[0-9]+)?) ]]; then
+        echo "${BASH_REMATCH[1]}"
+        return
+    fi
+
+    echo "unknown"
+}
+
+DARWIN_VERSION=$(extract_version "$DARWIN_X86_64_ACTUAL_URL")
+LINUX_VERSION=$(extract_version "$LINUX_X86_64_ACTUAL_URL")
+
+echo "Detected Darwin version: $DARWIN_VERSION"
+echo "Detected Linux version: $LINUX_VERSION"
+
+get_nix_hash() {
+    local url="$1"
+    local name="$2"
+    nix-prefetch-url --name "$name" "$url" 2>/dev/null || echo "0000000000000000000000000000000000000000000000000000"
+}
+
+LINUX_AARCH64_HASH=$(get_nix_hash "$LINUX_AARCH64_ACTUAL_URL" "dingtalk-linux-aarch64")
+LINUX_X86_64_HASH=$(get_nix_hash "$LINUX_X86_64_ACTUAL_URL" "dingtalk-linux-amd64")
+DARWIN_AARCH64_HASH=$(get_nix_hash "$DARWIN_AARCH64_ACTUAL_URL" "dingtalk-mac-arm64")
+DARWIN_X86_64_HASH=$(get_nix_hash "$DARWIN_X86_64_ACTUAL_URL" "dingtalk-mac-universal")
+
+to_sri() {
+    local hash="$1"
+    if [[ "$hash" == "0000000000000000000000000000000000000000000000000000" ]]; then
+        echo "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+    else
+        nix hash to-sri --type sha256 "$hash" 2>/dev/null || echo "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+    fi
+}
+
+cat > sources.nix << EOF
+# Generated by ./update.sh - do not update manually.
+# Last updated: $(date +%F)
+
+{ fetchurl }:
+{
+  aarch64-darwin = {
+    version = "$DARWIN_VERSION";
+    src = fetchurl {
+      url = "$DARWIN_AARCH64_ACTUAL_URL";
+      hash = "$(to_sri "$DARWIN_AARCH64_HASH")";
+    };
+  };
+  x86_64-darwin = {
+    version = "$DARWIN_VERSION";
+    src = fetchurl {
+      url = "$DARWIN_X86_64_ACTUAL_URL";
+      hash = "$(to_sri "$DARWIN_X86_64_HASH")";
+    };
+  };
+  aarch64-linux = {
+    version = "$LINUX_VERSION";
+    src = fetchurl {
+      url = "$LINUX_AARCH64_ACTUAL_URL";
+      hash = "$(to_sri "$LINUX_AARCH64_HASH")";
+    };
+  };
+  x86_64-linux = {
+    version = "$LINUX_VERSION";
+    src = fetchurl {
+      url = "$LINUX_X86_64_ACTUAL_URL";
+      hash = "$(to_sri "$LINUX_X86_64_HASH")";
+    };
+  };
+}
+EOF
+
+echo "Successfully generated sources.nix"
