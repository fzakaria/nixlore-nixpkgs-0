From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] splayer-next: 1.1.0 -> 1.2.0
Date: Sun, 25 Oct 2026 04:01:43 +0000
Message-ID: <578621.patch.e720ae7df9d9@nixpkgs.nixlore.dev>
In-Reply-To: <578621@nixpkgs.nixlore.dev>
References: <578621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578621/commits/e720ae7df9d95a17c7e6980312350493184c11c4
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splayer-next/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
index 5bae081e2aa6..839d80da2f3d 100644
--- a/pkgs/by-name/sp/splayer-next/package.nix
+++ b/pkgs/by-name/sp/splayer-next/package.nix
@@ -2,11 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
-  electron_43,
+  electron_44,
   rustPlatform,
   cargo,
   rustc,
@@ -17,6 +17,7 @@
   alsa-lib,
   libpulseaudio,
   pipewire,
+  dbus,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -24,19 +25,19 @@
   removeReferencesTo,
 }:
 let
-  electron = electron_43;
-  pnpm = pnpm_11;
+  electron = electron_44;
+  pnpm = pnpm_12;
   shareDir = "$out/share/SPlayer-Next";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "splayer-next";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "SPlayer-Dev";
     repo = "SPlayer-Next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ypdEoVtK7ZkrlUycfXgyE4Ki+WPHuzARj15WtbjlNCo=";
+    hash = "sha256-0t16eXRb0B1We6m8Ks1+uPgD1mW19HztChEgq1oap1Q=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -55,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-Ll+nfLfKQapsBc/vGabmd4xuSvYg/XnyLBg9w9hYlhY=";
+    hash = "sha256-LA1B96BjvaTHKFI1IxkNfnFAy2D9DgmRjKAegWkJtIw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-36PeEuqq/ZNUG+gmPiQbIUt8cpTGF7+9lhCX6YftMr4=";
+    hash = "sha256-9doP83tZlKM8Hsu+NHYOLLWq1RWFS+IGB2oOXwA4d2g=";
   };
 
   nativeBuildInputs = [
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libpulseaudio
     pipewire
+    dbus
   ];
 
   env = {
