From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chataigne: init at 1.9.24
Date: Mon, 28 Jul 2025 23:12:49 +0000
Message-ID: <429215.patch.c656e00a21df@nixpkgs.nixlore.dev>
In-Reply-To: <429215@nixpkgs.nixlore.dev>
References: <429215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429215/commits/c656e00a21df6c42d6b57e9f8abf6cdf20e7b1ce
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chataigne/package.nix | 170 ++++++++++++++++++++++++++
 pkgs/by-name/ch/chataigne/update.sh   |  42 +++++++
 2 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/ch/chataigne/package.nix
 create mode 100755 pkgs/by-name/ch/chataigne/update.sh

diff --git a/pkgs/by-name/ch/chataigne/package.nix b/pkgs/by-name/ch/chataigne/package.nix
new file mode 100644
index 000000000000..0898a7700de4
--- /dev/null
+++ b/pkgs/by-name/ch/chataigne/package.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  xar,
+  cpio,
+  #curlWithGnuTls,
+  #autoPatchelfHook,
+}:
+
+let
+  version = "1.9.24";
+  pname = "chataigne";
+
+  platformInfo =
+    {
+      x86_64-linux = {
+        arch = "linux-x64";
+        ext = "AppImage";
+        hash = "sha256-cxvdrFVBvFIVCUZyCpTb1IyrM0oRlE6mlwzi+k3Aiy4=";
+      };
+      aarch64-linux = {
+        # compiled with QEMU -cpu max:cortex-a53
+        # using cpuinfo https://github.com/pguyot/arm-runner-action/blob/main/cpuinfo/raspberrypi_zero2_w_arm64
+        arch = "linux-aarch64";
+        ext = "AppImage";
+        hash = "sha256-x/70U6JmN/x502PuO0uTlI8HXw5kBKcw8IvnFCygS18=";
+      };
+      armv6l-linux = { # lib.systems.examples.raspberryPi
+        # named armv8 on Chataigne's website
+        # compiled with QEMU -cpu arm1176:cortex-a53
+        # using cpuinfo https://github.com/pguyot/arm-runner-action/blob/main/cpuinfo/raspberrypi_zero_w
+        arch = "linux-armhf";
+        ext = "AppImage";
+        hash = "sha256-VSSZnlKdHHg7h/QdF64Ggy06pIsWFpHq/Dz7g4QYHgQ=";
+      };
+      x86_64-darwin = {
+        arch = "osx-intel";
+        ext = "pkg";
+        hash = "sha256-E7z7O/oI8KWXUEo4wV9awqolAW6tCuYzOfyGkGdul10=";
+      };
+      aarch64-darwin = {
+        arch = "osx-silicon";
+        ext = "pkg";
+        hash = "sha256-KBEeNs3daAeomtGcvRyx0iX1uorsRUAj7abax/xF/H8=";
+      };
+      x86_64-windows = {
+        arch = "win-x64";
+        ext = "exe";
+        hash = "sha256-FCFoZDlHZ6BgNycTOPx9cIEOVr9BQQwysDL+M6Dq78Y=";
+      };
+      # Windows 7 version also exists
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://benjamin.kuperberg.fr/chataigne/user/data/Chataigne-${platformInfo.arch}-${version}.${platformInfo.ext}";
+    hash = platformInfo.hash;
+  };
+
+  meta = {
+    description = "Artist-friendly Modular Machine for Art and Technology";
+    homepage = "https://github.com/benkuper/Chataigne";
+    downloadPage = "https://benjamin.kuperberg.fr/chataigne/en";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.axka ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+      "x86_64-windows"
+      "x86_64-windows7"
+    ];
+  };
+
+  # .desktop and icons
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+if platformInfo.ext == "AppImage" then
+  appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    # unshareIpc=false etc.?
+
+    #nativeBuildInputs = [
+    #  autoPatchelfHook
+    #];
+
+    passthru.updateScript = ./update.sh;
+
+    #buildInputs = [
+    #];
+    extraPkgs = pkgs: with pkgs; [
+      curlWithGnuTls
+      bluez
+      avahi
+      libGL
+    ];
+    # TODO: read pkgs.code-cursor derivation
+
+    /*
+      extraInstallCommands = ''
+        substituteInPlace $out/share/applications/${pname}.desktop \
+          --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
+      '';
+    */
+  }
+else if platformInfo.ext == "pkg" then
+  # macOS
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    nativeBuildInputs = [
+      makeWrapper
+      xar
+      cpio
+    ];
+
+    unpackPhase = ''
+      xar -xf $src
+      echo after xar
+      ls -al # TODO: remove!!
+      zcat < Chataigne.pkg/Payload | cpio -i
+      echo after cpio
+      ls -al # TODO: remove!!
+    '';
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      mkdir -p $out/Applications
+      # TODO: not sure if this is right
+      cp -R Chataigne.app $out/Applications/
+    '';
+  }
+else if platformInfo.ext == "exe" then
+  # Windows
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      install -D $src $out/bin/Chataigne.exe
+    '';
+  }
+else
+  throw "infallible"
diff --git a/pkgs/by-name/ch/chataigne/update.sh b/pkgs/by-name/ch/chataigne/update.sh
new file mode 100755
index 000000000000..5ed87cd8806d
--- /dev/null
+++ b/pkgs/by-name/ch/chataigne/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl ripgrep
+
+set -eu -o pipefail
+
+scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+nixpkgs=$(realpath "$scriptDir"/../../../..)
+
+# update-source-version and nix-instantiate expect to be at the root of nixpkgs
+cd "$nixpkgs"
+
+echo >&2 '=== Obtaining version data...'
+version=$(curl -L https://benjamin.kuperberg.fr/chataigne/en | rg -o "selectFileToDownload\('win-x64-([0-9]+.[0-9]+.[0-9]+).exe'" -r '$1')
+currentVersion=$(nix-instantiate --raw --eval --strict -A chataigne.version)
+
+if [[ "$currentVersion" = "$version" ]]; then
+    echo >&2 '=== No version change. Skipping!'
+    exit 0
+fi
+
+echo >&2 '=== Updating package.nix ...'
+
+# TODO: recommend this to zoom-us maintainer instead of prefetch and --system
+doCross() {
+    systemExample=${1?'Missing system example argument'}
+    shift
+    versionArg=${1?'Missing version argument'}
+    shift
+
+    echo >&2 "==== Updating system example $systemExample ..."
+    update-source-version pkgsCross."$systemExample".chataigne "$versionArg" --ignore-same-version --print-changes
+}
+
+# First update version, then just hashes
+doCross gnu64 "$version"
+doCross aarch64-multiplatform ''
+doCross raspberryPi ''
+doCross x86_64-darwin ''
+doCross aarch64-darwin ''
+doCross mingwW64 ''
+
+echo >&2 '=== Done!'
