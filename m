From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] splayer: 3.0.0-beta.7 -> 3.0.0-beta.8.2025
Date: Sun, 22 Feb 2026 03:18:39 +0000
Message-ID: <492927.patch.453bf97ca9c3@nixpkgs.nixlore.dev>
In-Reply-To: <492927@nixpkgs.nixlore.dev>
References: <492927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492927/commits/453bf97ca9c34b56150f4da7fcca83a6d423862a
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20d15da7ea480e62f891187c12c22d008b8c6440)
---
 pkgs/by-name/sp/splayer/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
index 5f473ce8ea42..5a55cd62eb06 100644
--- a/pkgs/by-name/sp/splayer/package.nix
+++ b/pkgs/by-name/sp/splayer/package.nix
@@ -7,6 +7,9 @@
   pnpm_10,
   nodejs,
   electron,
+  rustPlatform,
+  cargo,
+  rustc,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -14,14 +17,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "splayer";
-  version = "3.0.0-beta.7";
+  version = "3.0.0-beta.8.2025";
 
   src = fetchFromGitHub {
     owner = "imsyy";
     repo = "SPlayer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = false;
-    hash = "sha256-W4XvYQ0O3Qnr9kRxTxt21UkU5dw66ww1qpIY3ph3elE=";
+    hash = "sha256-LS9Z+dfL50ICaF8WskiKswl3LD7aSrpJHu6DY9m6ByE=";
   };
 
   pnpm = pnpm_10;
@@ -34,13 +37,25 @@ stdenv.mkDerivation (finalAttrs: {
       pnpm
       ;
     fetcherVersion = 2;
-    hash = "sha256-lcSecyT55hFtRFPK7xtPhSbXynGIOgKIfV5T5tDQzfA=";
+    hash = "sha256-t1pZJ7j+VyvXSTctNVg2XkoQ4CA6DlkxOlK9akDghUU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-LJuY9BFI+/GSckilZCXs3cw1EEG5Oy/iSljIABqsD/E=";
   };
 
   nativeBuildInputs = [
     pnpmConfigHook
     finalAttrs.pnpm
     nodejs
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
     makeWrapper
     copyDesktopItems
   ];
@@ -51,6 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
     cp .env.example .env
   '';
 
+  postPatch = ''
+    # Workaround for https://github.com/electron/electron/issues/31121
+    substituteInPlace electron/main/utils/native-loader.ts \
+      --replace-fail 'process.resourcesPath' "'$out/share/splayer/resources'"
+  '';
+
   buildPhase = ''
     runHook preBuild
 
