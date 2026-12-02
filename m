From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krunker: drop
Date: Wed, 02 Dec 2026 23:47:30 +0000
Message-ID: <596855.patch.6c4403d753a9@nixpkgs.nixlore.dev>
In-Reply-To: <596855@nixpkgs.nixlore.dev>
References: <596855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596855/commits/6c4403d753a958036ce70b9d35363a89a368007a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/kr/krunker/darwin.nix  | 32 ----------------
 pkgs/by-name/kr/krunker/linux.nix   | 30 ---------------
 pkgs/by-name/kr/krunker/package.nix | 34 -----------------
 pkgs/by-name/kr/krunker/update.sh   | 58 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 5 files changed, 1 insertion(+), 154 deletions(-)
 delete mode 100644 pkgs/by-name/kr/krunker/darwin.nix
 delete mode 100644 pkgs/by-name/kr/krunker/linux.nix
 delete mode 100644 pkgs/by-name/kr/krunker/package.nix
 delete mode 100755 pkgs/by-name/kr/krunker/update.sh

diff --git a/pkgs/by-name/kr/krunker/darwin.nix b/pkgs/by-name/kr/krunker/darwin.nix
deleted file mode 100644
index e5c0be3a8c46..000000000000
--- a/pkgs/by-name/kr/krunker/darwin.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  makeBinaryWrapper,
-  undmg,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "krunker";
-  version = "2.1.3";
-
-  src = fetchurl {
-    url = "https://client2.krunker.io/Official%20Krunker.io%20Client-${finalAttrs.version}.dmg";
-    hash = "sha512-brvrOPCsXkkrUGcRxsa8bzpFsrY7GF3llt29ZIax6dC0XBsILKXUleESJ5LpurMOgSBsfxNYjZLPJhicIAtuUA==";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    undmg
-  ];
-
-  postInstall = ''
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
-
-    makeBinaryWrapper \
-      $out/Applications/Official\ Krunker.io\ Client.app/Contents/MacOS/Official\ Krunker.io\ Client \
-      $out/bin/krunker
-  '';
-})
diff --git a/pkgs/by-name/kr/krunker/linux.nix b/pkgs/by-name/kr/krunker/linux.nix
deleted file mode 100644
index d2a0f7faa570..000000000000
--- a/pkgs/by-name/kr/krunker/linux.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ appimageTools, fetchurl }:
-
-let
-  pname = "krunker";
-  version = "2.1.3";
-
-  appId = "io.krunker.desktop";
-
-  src = fetchurl {
-    url = "https://client2.krunker.io/Official%20Krunker.io%20Client-${version}.AppImage";
-    hash = "sha512-a8E5heLsKXOtv/wRKlrnV0GD48cY1mOiSSDW93c7YZ+HoeuBQDxtRaHKg5EqU51Yi+d4tPF5nOh10jZW36c7WQ==";
-  };
-
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    mkdir -p $out/share/{applications,pixmaps}
-    install -Dm644 ${appimageContents}/${appId}.desktop -t $out/share/applications
-    install -Dm644 ${appimageContents}/${appId}.png -t $out/share/pixmaps
-
-    substituteInPlace $out/share/applications/${appId}.desktop \
-      --replace-fail 'Exec=AppRun' "Exec=$pname"
-  '';
-}
diff --git a/pkgs/by-name/kr/krunker/package.nix b/pkgs/by-name/kr/krunker/package.nix
deleted file mode 100644
index f0f7eb300533..000000000000
--- a/pkgs/by-name/kr/krunker/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-}:
-
-let
-  package =
-    if stdenv.hostPlatform.isDarwin then callPackage ./darwin.nix { } else callPackage ./linux.nix { };
-in
-
-package.overrideAttrs (
-  finalAttrs: oldAttrs: {
-    passthru = {
-      updateScript = ./update.sh;
-    }
-    // oldAttrs.passthru or { };
-
-    # Point `nix edit`, etc. to the file that defines the attribute, not this
-    # entry point
-    pos = builtins.unsafeGetAttrPos "pname" finalAttrs;
-
-    meta = {
-      description = "Easy to get into fully moddable First Person Shooter with advanced movement mechanics";
-      homepage = "https://krunker.io";
-      license = lib.licenses.unfree;
-      maintainers = with lib.maintainers; [ getchoo ];
-      mainProgram = "krunker";
-      platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    }
-    // oldAttrs.meta or { };
-  }
-)
diff --git a/pkgs/by-name/kr/krunker/update.sh b/pkgs/by-name/kr/krunker/update.sh
deleted file mode 100755
index 9d68f1239f73..000000000000
--- a/pkgs/by-name/kr/krunker/update.sh
+++ /dev/null
@@ -1,58 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell --pure -i bash -p bash cacert common-updater-scripts curl yq
-# shellcheck shell=bash
-set -euo pipefail
-
-root=$(readlink -f "$0" | xargs dirname)
-script_name="krunker-update"
-updater_url="client2.krunker.io"
-
-log() {
-    echo "$script_name: $*"
-}
-
-panic() {
-    log "$*"
-    exit 1
-}
-
-update() {
-    platform="${1:-}"
-    if [ -z "$platform" ]; then
-        panic "error: a platform must be supplied to \`update()\`!"
-    fi
-
-    nixfile="$root"/"$platform".nix
-    if [ ! -f "$nixfile" ]; then
-        panic "error: $platform is not supported!"
-    fi
-
-    electron_suffix=""
-    system="x86_64-linux"
-    if [ "$platform" == "darwin" ]; then
-        electron_suffix="-mac"
-        system="aarch64-darwin"
-    elif [ "$platform" == "linux" ]; then
-        electron_suffix="-linux"
-    fi
-
-    url="https://$updater_url/latest${electron_suffix}.yml"
-    log "fetching update information from from $url"
-    response="$(curl -sSL "$url")"
-    version="$(yq --raw-output '.version' <<<"$response")"
-    sha512="$(yq \
-        --raw-output \
-        '.files | map(select(.url | contains("dmg") or contains("AppImage"))) | first | .sha512' \
-        <<<"$response")"
-
-    update-source-version krunker "$version" sha512-"$sha512" --file="$nixfile" --system="$system"
-}
-
-supported_platforms=(
-    "darwin"
-    "linux"
-)
-
-for platform in "${supported_platforms[@]}"; do
-    update "$platform"
-done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c07cdaa64c5f..c270b152ab29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1412,6 +1412,7 @@ mapAliases {
   kops_1_32 = throw "'kops_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-17
   kops_1_33 = throw "'kops_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-17
   krb5Full = throw "'krb5Full' has been renamed to/replaced by 'krb5'"; # Converted to throw 2025-10-27
+  krunker = throw "'krunker' has been removed because it was using EOL electron and chromium versions"; # Added 2026-12-02
   krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   ksmoothdock = throw "'ksmoothdock' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01
