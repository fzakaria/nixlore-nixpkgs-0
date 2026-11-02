From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] element-desktop: 1.12.30 -> 1.12.33
Date: Mon, 02 Nov 2026 13:11:43 +0000
Message-ID: <582228.patch.279b572d8285@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/279b572d8285322d739877563ff37fcfd7fe8464
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.33
Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.32
Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.31
Diff: https://github.com/element-hq/element-web/compare/v1.12.30...v1.12.33
(cherry picked from commit 5c02a4936acc1c486675941248a46c8e87230ba1)
---
 pkgs/by-name/el/element-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index ee26e09e31ce..5bc24b283187 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   makeDesktopItem,
   nodejs,
-  electron_42,
+  electron_44,
   element-web,
   callPackage,
   typescript,
@@ -27,18 +27,18 @@
 
 let
   pnpm = pnpm_11;
-  electron = electron_42;
+  electron = electron_44;
   seshat = callPackage ./seshat { };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-desktop";
-  version = "1.12.30";
+  version = "1.12.33";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MdfIEfpWtYHmBGMX7d1S/PgUpHLTLIkVT28/LpeSm0=";
+    hash = "sha256-eNa91kkOPH4su4xp5Nejrd6Y1gnrNjHhjfoLRckpxAY=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-6Kyv9Hp6p04JVmDfAyMkb0AAbRqswthNvku0S42QzDA=";
+    hash = "sha256-x/fZlTMVrsYUzZJWZ6RTeDhrKh0Si+mnTbx0eESP/qM=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -104,8 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Not used here because we link element-web in installPhase, but electron-builder throws an error if it is not present
     asar p ${element-web} apps/desktop/webapp.asar
 
-    faketty pnpm -C apps/desktop exec nx build:ts
-    faketty pnpm -C apps/desktop exec nx build:res
+    faketty pnpm -C apps/desktop exec nx build:ts --outputStyle=static
+    faketty pnpm -C apps/desktop exec nx build:res --outputStyle=static
     pnpm -C apps/desktop exec electron-builder --dir -c.electronDist=electron-dist -c.electronVersion=${electron.version} -c.mac.identity=null
 
     cd apps/desktop
