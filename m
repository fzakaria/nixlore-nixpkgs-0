From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fastmail-desktop: 1.0.0 -> 1.0.3, add linux support
Date: Sun, 19 Oct 2025 18:09:13 +0000
Message-ID: <453579.patch.92e6ad6fc872@nixpkgs.nixlore.dev>
In-Reply-To: <453579@nixpkgs.nixlore.dev>
References: <453579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453579/commits/92e6ad6fc87270af62a059b434840af1f11c75ca
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastmail-desktop/darwin.nix  | 27 +++++++
 pkgs/by-name/fa/fastmail-desktop/linux.nix   | 84 ++++++++++++++++++++
 pkgs/by-name/fa/fastmail-desktop/package.nix | 36 ++++-----
 pkgs/by-name/fa/fastmail-desktop/sources.nix | 20 +++++
 pkgs/by-name/fa/fastmail-desktop/update.sh   | 41 ++++++++++
 5 files changed, 188 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/fa/fastmail-desktop/darwin.nix
 create mode 100644 pkgs/by-name/fa/fastmail-desktop/linux.nix
 create mode 100644 pkgs/by-name/fa/fastmail-desktop/sources.nix
 create mode 100755 pkgs/by-name/fa/fastmail-desktop/update.sh

diff --git a/pkgs/by-name/fa/fastmail-desktop/darwin.nix b/pkgs/by-name/fa/fastmail-desktop/darwin.nix
new file mode 100644
index 000000000000..6e815849081c
--- /dev/null
+++ b/pkgs/by-name/fa/fastmail-desktop/darwin.nix
@@ -0,0 +1,27 @@
+{
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -R Fastmail.app $out/Applications/
+  '';
+
+  dontBuild = true;
+
+  # Fastmail is notarized
+  dontFixup = true;
+}
diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
new file mode 100644
index 000000000000..63d8fbeb2ef9
--- /dev/null
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -0,0 +1,84 @@
+{
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+  lib,
+  stdenvNoCC,
+  appimageTools,
+  asar,
+  autoPatchelfHook,
+  makeWrapper,
+  electron,
+  libXScrnSaver,
+  libXtst,
+  libappindicator,
+  libgcc,
+  musl,
+  vips,
+}:
+let
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version passthru;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asar
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libgcc
+    musl
+    vips
+  ];
+
+  libPath = lib.makeLibraryPath [
+    libXScrnSaver
+    libXtst
+    libappindicator
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/opt"
+    cp -r --no-preserve=mode "${appimageContents}/resources" "$out/opt/fastmail"
+    asar extract "$out/opt/fastmail/app.asar" "$out/opt/fastmail/app.asar.unpacked"
+    rm "$out/opt/fastmail/app.asar"
+
+    install -D "${appimageContents}/production.desktop" "$out/share/applications/fastmail.desktop"
+    substituteInPlace "$out/share/applications/fastmail.desktop" \
+      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=fastmail" \
+      --replace-fail "Icon=production" "Icon=fastmail" \
+
+    for res in 16 24 32 48 64 128 256 512 1024; do
+      resdir="''${res}x''${res}"
+      mkdir -p "$out/share/icons/hicolor/$resdir/apps"
+      cp -r --no-preserve=mode \
+        "${appimageContents}/usr/share/icons/hicolor/$resdir/apps/production.png" \
+        "$out/share/icons/hicolor/$resdir/apps/fastmail.png"
+    done
+
+    makeWrapper "${electron}/bin/electron" "$out/bin/fastmail" \
+      --add-flags "$out/opt/fastmail/app.asar.unpacked" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}:$out/opt/fastmail \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    mainProgram = "fastmail";
+  };
+})
diff --git a/pkgs/by-name/fa/fastmail-desktop/package.nix b/pkgs/by-name/fa/fastmail-desktop/package.nix
index 5e0bb16ac1dc..d05a182e80be 100644
--- a/pkgs/by-name/fa/fastmail-desktop/package.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/package.nix
@@ -1,34 +1,30 @@
 {
   lib,
+  callPackage,
   stdenvNoCC,
+  fetchurl,
   fetchzip,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "fastmail-desktop";
-  version = "1.0.0";
-
-  src = fetchzip {
-    url = "https://dl.fastmailcdn.com/desktop/production/mac/arm64/Fastmail-${finalAttrs.version}-arm64-mac.zip";
-    hash = "sha256-wIWU0F08wEQeLjbZz2LqahfyeOfowC+dDQkeMZI6gbk=";
-    stripRoot = false;
-  };
+let
+  inherit (stdenvNoCC.hostPlatform) isDarwin system;
 
-  installPhase = ''
-    mkdir -p $out/Applications
-    cp -R Fastmail.app $out/Applications/
-  '';
-
-  dontBuild = true;
+  sources = import ./sources.nix { inherit fetchurl fetchzip; };
+in
+callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
+  pname = "fastmail-desktop";
+  inherit (sources.${system} or (throw "Unsupported system: ${system}")) version src;
 
-  # Fastmail is notarized
-  dontFixup = true;
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Dedicated desktop app for Fastmail";
     homepage = "https://www.fastmail.com/blog/desktop-app/";
     license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = [ lib.maintainers.Enzime ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-linux"
+    ];
   };
-})
+}
diff --git a/pkgs/by-name/fa/fastmail-desktop/sources.nix b/pkgs/by-name/fa/fastmail-desktop/sources.nix
new file mode 100644
index 000000000000..da373f653e94
--- /dev/null
+++ b/pkgs/by-name/fa/fastmail-desktop/sources.nix
@@ -0,0 +1,20 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2025-10-30
+{ fetchurl, fetchzip }:
+{
+  aarch64-darwin = {
+    version = "1.0.3";
+    src = fetchzip {
+      url = "https://dl.fastmailcdn.com/desktop/production/mac/arm64/Fastmail-1.0.3-arm64-mac.zip";
+      hash = "sha512-lqJj0tTwOJx1jzzXtlKOOduUEtSgVHpQCM5WkbXjmOh2OejLRcdJ1Y9CxvZJGSPBGWrErKzytMOB8QmJ1BkIdw==";
+      stripRoot = false;
+    };
+  };
+  x86_64-linux = {
+    version = "1.0.3";
+    src = fetchurl {
+      url = "https://dl.fastmailcdn.com/desktop/production/linux/x64/Fastmail-1.0.3.AppImage";
+      hash = "sha512-L+h0GHAAlZndB4Q5Z7GiHuZqv1kTF5yCAJYYb9tPXnHfdcrwHvfBRnixEnVPPia46rp2IJ56z4ZS8RSut3ATFQ==";
+    };
+  };
+}
diff --git a/pkgs/by-name/fa/fastmail-desktop/update.sh b/pkgs/by-name/fa/fastmail-desktop/update.sh
new file mode 100755
index 000000000000..52c07e300a96
--- /dev/null
+++ b/pkgs/by-name/fa/fastmail-desktop/update.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash --pure -p cacert curl yq nix
+
+set -euo pipefail
+
+cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
+
+x86_64_linux_info=$(curl -fsS "https://dl.fastmailcdn.com/desktop/production/linux/x64/latest-linux.yml")
+aarch64_darwin_info=$(curl -fsS "https://dl.fastmailcdn.com/desktop/production/mac/arm64/latest-mac.yml")
+
+x86_64_linux_version=$(yq -r '.version' <<<"$x86_64_linux_info")
+aarch64_darwin_version=$(yq -r '.version' <<<"$aarch64_darwin_info")
+
+x86_64_linux_url="https://dl.fastmailcdn.com/desktop/production/linux/x64/$(yq -r '.path' <<<"$x86_64_linux_info")"
+aarch64_darwin_url="https://dl.fastmailcdn.com/desktop/production/mac/arm64/$(yq -r '.path' <<<"$aarch64_darwin_info")"
+
+x86_64_linux_hash=$(nix-hash --type sha512 --to-sri "$(yq -r '.sha512' <<<"$x86_64_linux_info")")
+aarch64_darwin_hash=$(nix-hash --type sha512 --to-sri "$(yq -r '.sha512' <<<"$aarch64_darwin_info")")
+
+cat >sources.nix <<EOF
+# Generated by ./update.sh - do not update manually!
+# Last updated: $(date +%F)
+{ fetchurl, fetchzip }:
+{
+  aarch64-darwin = {
+    version = "$aarch64_darwin_version";
+    src = fetchzip {
+      url = "$aarch64_darwin_url";
+      hash = "$aarch64_darwin_hash";
+      stripRoot = false;
+    };
+  };
+  x86_64-linux = {
+    version = "$x86_64_linux_version";
+    src = fetchurl {
+      url = "$x86_64_linux_url";
+      hash = "$x86_64_linux_hash";
+    };
+  };
+}
+EOF
