From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] various: test with `verifyDesktopItemsHook`
Date: Sat, 29 Aug 2026 12:46:15 +0000
Message-ID: <557684.patch.74c347f953dd@nixpkgs.nixlore.dev>
In-Reply-To: <557684@nixpkgs.nixlore.dev>
References: <557684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557684/commits/74c347f953dd082879721febc2eb33c48dcdddff
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafx2/package.nix     |  4 ++++
 pkgs/by-name/ni/nifskope/package.nix   |  4 ++++
 pkgs/by-name/st/stupidterm/package.nix |  4 ++++
 pkgs/by-name/xc/xcpc/package.nix       | 11 +++++++----
 4 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafx2/package.nix b/pkgs/by-name/gr/grafx2/package.nix
index 83dfd7878094..a9cff314c527 100644
--- a/pkgs/by-name/gr/grafx2/package.nix
+++ b/pkgs/by-name/gr/grafx2/package.nix
@@ -13,6 +13,7 @@
   lua5,
   pkg-config,
   zlib,
+  verifyDesktopItemsHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,6 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage misc/unix/grafx2.1
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ verifyDesktopItemsHook ];
+
   meta = {
     homepage = "http://grafx2.eu/";
     description = "Ultimate 256-color painting program";
diff --git a/pkgs/by-name/ni/nifskope/package.nix b/pkgs/by-name/ni/nifskope/package.nix
index 0c19da4fe22d..fb9d88317368 100644
--- a/pkgs/by-name/ni/nifskope/package.nix
+++ b/pkgs/by-name/ni/nifskope/package.nix
@@ -7,6 +7,7 @@
   zlib,
   libsForQt5,
   fetchpatch,
+  verifyDesktopItemsHook,
 }:
 
 stdenv.mkDerivation {
@@ -74,6 +75,9 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ verifyDesktopItemsHook ];
+
   meta = {
     homepage = "https://github.com/niftools/nifskope";
     description = "Tool for analyzing and editing NetImmerse/Gamebryo '*.nif' files";
diff --git a/pkgs/by-name/st/stupidterm/package.nix b/pkgs/by-name/st/stupidterm/package.nix
index 749ffdb8c2eb..eb3ea89770ee 100644
--- a/pkgs/by-name/st/stupidterm/package.nix
+++ b/pkgs/by-name/st/stupidterm/package.nix
@@ -6,6 +6,7 @@
   vte,
   gtk3,
   pcre2,
+  verifyDesktopItemsHook,
   nixosTests,
 }:
 
@@ -42,6 +43,9 @@ stdenv.mkDerivation {
       --replace "Exec=st" "Exec=$out/bin/stupidterm"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ verifyDesktopItemsHook ];
+
   passthru.tests.test = nixosTests.terminal-emulators.stupidterm;
 
   meta = {
diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index 67293854b9e1..af95b2f8e5e9 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   wrapGAppsHook3,
   libepoxy,
+  verifyDesktopItemsHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,12 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     install -D $out/share/pixmaps/xcpc.png -t $out/share/icons/hicolor/64x64/apps
     rm -r $out/share/pixmaps
-    substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
-      "$out/bin/" ""
-    substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
-      "$out/share/pixmaps/" ""
+    substituteInPlace $out/share/applications/xcpc.desktop \
+      --replace-fail "$out/bin/" "" \
+      --replace-fail "$out/share/pixmaps/xcpc.png" "xcpc"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ verifyDesktopItemsHook ];
+
   meta = {
     description = "Portable Amstrad CPC 464/664/6128 emulator written in C";
     homepage = "https://www.xcpc-emulator.net";
