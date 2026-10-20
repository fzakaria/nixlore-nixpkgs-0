From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-desktop: 1.12.30 -> 1.12.33
Date: Tue, 20 Oct 2026 19:37:14 +0000
Message-ID: <576521.patch.5c02a4936acc@nixpkgs.nixlore.dev>
In-Reply-To: <576521@nixpkgs.nixlore.dev>
References: <576521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576521/commits/5c02a4936acc1c486675941248a46c8e87230ba1
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.33
Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.32
Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.31
Diff: https://github.com/element-hq/element-web/compare/v1.12.30...v1.12.33
---
 pkgs/by-name/el/element-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index cfc2a26fc1c3..36b62357ea70 100644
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
   typescript_7,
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
