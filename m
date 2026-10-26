From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 19.1.0 -> 19.3.1
Date: Mon, 26 Oct 2026 18:30:18 +0000
Message-ID: <579336.patch.cef5dd488f19@nixpkgs.nixlore.dev>
In-Reply-To: <579336@nixpkgs.nixlore.dev>
References: <579336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579336/commits/cef5dd488f19de10069cc2f133bed51836b2f911
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest version. On linux, this also switches out the
embedded sass compiler with a nixpkgs one, since the embedded one does
not work out of the box. dart-sass is not packaged for darwin in
nixpkgs, so i am unsure if this will outright fail to compile on darwin,
or if sass-embedded has a darwin compilation it ships. Due to lighter
sandboxing on darwin, that would probably still build, but the import
from nixpkgs is gated on stdenv.hostPlatform.isLinux. Also disable tool
tests, since those require git (among other programs and we do not care
about testing their tooling).
---
 .../by-name/su/super-productivity/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 1adbd45b25d2..585cb693af8c 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -1,4 +1,5 @@
 {
+  dart-sass,
   buildNpmPackage,
   copyDesktopItems,
   electron_43,
@@ -20,7 +21,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "19.1.0";
+  version = "19.3.1";
 
   inherit nodejs;
 
@@ -28,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iWiWVUGr3qGcfYqCJg9hkXSTM1eWarYZgWspj3+Bn0Q=";
+    hash = "sha256-RlDpD+dfJiMjXlbVq1hW16eyt+S/IFGiJvoce6ZWAEM=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -74,7 +75,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-vP3wVozl/7KKnJ4CcOzXsljCdQ3Z83Rm0zYEyg1Ce0c=";
+      hash = "sha256-iTgJhGIbp7PFTiVAn1MQiY5PPNEJ/kcz+dBRUlAoLfw=";
     }
   );
 
@@ -101,6 +102,7 @@ buildNpmPackage (finalAttrs: {
     cargo
     copyDesktopItems
     rustPlatform.cargoSetupHook
+    dart-sass
   ];
 
   postPatch = ''
@@ -112,6 +114,11 @@ buildNpmPackage (finalAttrs: {
     # not our app directory, so it would search the wrong location.
     substituteInPlace electron/idle-time-handler.ts \
       --replace-fail "path.dirname(process.execPath)" "path.dirname(app.getAppPath())"
+
+    # Super Productivity tests internal tools here, which make calls to i. e. git.
+    # We do not use those tools, so we do not need to test them.
+    substituteInPlace package.json \
+      --replace-fail "npm run test:tools" "true"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # build/icon.icns is checked in and already contains all ten macOS icon
@@ -120,6 +127,12 @@ buildNpmPackage (finalAttrs: {
       --replace-fail "beforePack: ./tools/beforePack.js" ""
   '';
 
+  preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Use system dart-sass, rather than the packaged one from node_modules, which fails due to dynamic linking
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["dart-sass"];'
+  '';
+
   buildPhase = ''
     runHook preBuild
 
