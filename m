From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hterm: drop
Date: Thu, 13 Aug 2026 16:46:07 +0000
Message-ID: <552346.patch.cf6b2389a777@nixpkgs.nixlore.dev>
In-Reply-To: <552346@nixpkgs.nixlore.dev>
References: <552346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552346/commits/cf6b2389a777be9c0a3bea72959d340714bb292b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hterm has a hard dependency on GTK 2, which is being removed from
Nixpkgs, and as unfreee software we patchelf the binary for, it does not
seem like we can patch out this dependency or other common workarounds.
---
 pkgs/by-name/ht/hterm/package.nix | 72 -------------------------------
 pkgs/by-name/ht/hterm/update.sh   | 18 --------
 pkgs/top-level/aliases.nix        |  1 +
 3 files changed, 1 insertion(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/ht/hterm/package.nix
 delete mode 100755 pkgs/by-name/ht/hterm/update.sh

diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
deleted file mode 100644
index 38ca376ee5a5..000000000000
--- a/pkgs/by-name/ht/hterm/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cairo,
-  pango,
-  libpng,
-  expat,
-  fontconfig,
-  gtk2,
-  libsm,
-  autoPatchelfHook,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hterm";
-  version = "0.8.9";
-
-  src =
-    let
-      versionWithoutDots = builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version;
-    in
-    if stdenv.targetPlatform.is64bit then
-      fetchurl {
-        url = "https://www.der-hammer.info/terminal/hterm${versionWithoutDots}-linux-64.tgz";
-        hash = "sha256-DY+X7FaU1UBbNf/Kgy4TzBZiocQ4/TpJW3KLW1iu0M0=";
-      }
-    else
-      fetchurl {
-        url = "https://www.der-hammer.info/terminal/hterm${versionWithoutDots}-linux-32.tgz";
-        hash = "sha256-7wJFCpeXNMX94tk0QVc0T22cbv3ODIswFge5Cs0JhI8=";
-      };
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  buildInputs = [
-    cairo
-    pango
-    libpng
-    expat
-    fontconfig.lib
-    gtk2
-    libsm
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -m755 -D hterm $out/bin/hterm
-    install -m644 -D desktop/hterm.png -t $out/share/icons/hicolor/32x32/apps
-    install -m644 -D desktop/hterm.desktop $out/share/applications/hterm.desktop
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://www.der-hammer.info/pages/terminal.html";
-    changelog = "https://www.der-hammer.info/terminal/CHANGELOG.txt";
-    description = "Terminal program for serial communication";
-    # See https://www.der-hammer.info/terminal/LICENSE.txt
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = with lib.maintainers; [ zebreus ];
-    mainProgram = "hterm";
-  };
-})
diff --git a/pkgs/by-name/ht/hterm/update.sh b/pkgs/by-name/ht/hterm/update.sh
deleted file mode 100755
index 31966eec66d0..000000000000
--- a/pkgs/by-name/ht/hterm/update.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl
-# shellcheck shell=bash
-
-set -eu -o pipefail
-
-# The first valid version in the changelog should always be the latest version.
-version="$(curl https://www.der-hammer.info/terminal/CHANGELOG.txt | grep -m1 -Po '[0-9]+\.[0-9]+\.[0-9]+')"
-
-function update_hash_for_system() {
-    local system="$1"
-    # Reset the version number so the second architecture update doesn't get ignored.
-    update-source-version hterm 0 "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" --system="$system"
-    update-source-version hterm "$version" --system="$system"
-}
-
-update_hash_for_system x86_64-linux
-update_hash_for_system i686-linux
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dfa8982076c3..d2ebe0f946ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1102,6 +1102,7 @@ mapAliases {
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+  hterm = throw "'hterm' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-13
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   httperf = throw "'httperf' has been removed as it was unmaintained and broken"; # Added 2026-05-04
   httpfs2 = throw "'httpfs2' has been removed as it was unmaintained upstream"; # Added 2026-05-31
