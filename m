From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] treewide: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:30 +0000
Message-ID: <558890.patch.896209a15671@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/896209a156718dddecee937fafcdccc21c8771aa
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix    | 4 ++--
 pkgs/by-name/ad/adw-bluetooth/package.nix              | 4 ++--
 pkgs/by-name/an/angular-language-server/package.nix    | 4 ++--
 pkgs/by-name/au/authentik/package.nix                  | 4 ++--
 pkgs/by-name/au/autobrr/package.nix                    | 4 ++--
 pkgs/by-name/el/element-desktop/package.nix            | 4 ++--
 pkgs/by-name/ig/ignition/package.nix                   | 4 ++--
 pkgs/by-name/ir/ironcalc/frontend.nix                  | 4 ++--
 pkgs/by-name/qu/qui/package.nix                        | 4 ++--
 pkgs/by-name/sp/spectral-language-server/package.nix   | 4 ++--
 pkgs/by-name/su/surrealist/package.nix                 | 4 ++--
 pkgs/by-name/ty/typescript-language-server/package.nix | 4 ++--
 pkgs/by-name/vs/vscode-html-languageserver/package.nix | 8 ++++----
 pkgs/by-name/yc/ycmd/package.nix                       | 4 ++--
 pkgs/desktops/gnome/extensions/pop-shell/default.nix   | 4 ++--
 15 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 6c8bcba7963d..560b520bcc49 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -46,7 +46,7 @@
   stylish-haskell,
   tabnine,
   tmux,
-  typescript,
+  typescript_5,
   typescript-language-server,
   vim,
   which,
@@ -4691,7 +4691,7 @@ assertNoAdditions {
     postPatch = ''
       substituteInPlace lua/tsc/utils.lua --replace-fail \
       'bin_name = bin_name or "tsc"' \
-      'bin_name = bin_name or "${typescript}/bin/tsc"'
+      'bin_name = bin_name or "${typescript_5}/bin/tsc"'
     '';
 
     # Unit test
diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
index 2052e675c892..a9806c1918b4 100644
--- a/pkgs/by-name/ad/adw-bluetooth/package.nix
+++ b/pkgs/by-name/ad/adw-bluetooth/package.nix
@@ -7,7 +7,7 @@
   ninja,
   pkg-config,
   blueprint-compiler,
-  typescript,
+  typescript_5,
   desktop-file-utils,
   wrapGAppsHook4,
   gjs,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     blueprint-compiler
-    typescript
+    typescript_5
     desktop-file-utils
     wrapGAppsHook4
   ];
diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
index 48fad603a5d3..cb2848b6f2f6 100644
--- a/pkgs/by-name/an/angular-language-server/package.nix
+++ b/pkgs/by-name/an/angular-language-server/package.nix
@@ -11,7 +11,7 @@
   common-updater-scripts,
   jq,
   unzip,
-  typescript,
+  typescript_5,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "angular-language-server";
@@ -44,7 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     patchShebangs $out/lib/bin/ngserver $out/lib/index.js $out/lib/node_modules
     makeWrapper $out/lib/bin/ngserver $out/bin/ngserver \
       --prefix PATH : ${lib.makeBinPath [ nodejs ]} \
-      --add-flags "--tsProbeLocations ${typescript}/lib/node_modules/typescript --ngProbeLocations $out/lib/node_modules"
+      --add-flags "--tsProbeLocations ${typescript_5}/lib/node_modules/typescript --ngProbeLocations $out/lib/node_modules"
   '';
 
   passthru = {
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 0b2a898d7dac..6435ea996655 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -17,7 +17,7 @@
   perl,
   rustPlatform,
   go,
-  typescript,
+  typescript_5,
   makeSetupHook,
   writeShellScript,
 }:
@@ -102,7 +102,7 @@ let
     nativeBuildInputs = [
       nodejs
       openapi-generator-cli
-      typescript
+      typescript_5
     ];
 
     buildPhase = ''
diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index 9e39006c08dd..a03653c87d65 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -10,7 +10,7 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  typescript,
+  typescript_5,
   versionCheckHook,
 }:
 
@@ -32,7 +32,7 @@ let
       nodejs
       pnpmConfigHook
       pnpm_11
-      typescript
+      typescript_5
     ];
 
     sourceRoot = "${src.name}/web";
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index eb3e91e1491d..975a57b61319 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -8,7 +8,7 @@
   electron_42,
   element-web,
   callPackage,
-  typescript,
+  typescript_5,
   tsx,
   sqlcipher,
   # command line arguments which are always set
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     nodejs
     makeWrapper
-    typescript
+    typescript_5
     pnpm
     pnpmConfigHook
     tsx
diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
index 9013edbcd68d..249bf1acdada 100644
--- a/pkgs/by-name/ig/ignition/package.nix
+++ b/pkgs/by-name/ig/ignition/package.nix
@@ -10,7 +10,7 @@
   meson,
   ninja,
   pkg-config,
-  typescript,
+  typescript_5,
   wrapGAppsHook4,
 
   gjs,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    typescript
+    typescript_5
     wrapGAppsHook4
   ];
 
diff --git a/pkgs/by-name/ir/ironcalc/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend.nix
index d729b5943b8b..2713e44f742f 100644
--- a/pkgs/by-name/ir/ironcalc/frontend.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend.nix
@@ -10,7 +10,7 @@
   wasm-bindgen-cli_0_2_108,
   wasm-pack,
   nodejs,
-  typescript,
+  typescript_5,
   lld,
   writableTmpDirAsHomeHook,
 
@@ -38,7 +38,7 @@ let
       wasm-bindgen-cli_0_2_108
       wasm-pack
       nodejs
-      typescript
+      typescript_5
       lld
       writableTmpDirAsHomeHook
     ];
diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 9f8dba8bd577..ab22503247e8 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -9,7 +9,7 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  typescript,
+  typescript_5,
   versionCheckHook,
 }:
 buildGo126Module (finalAttrs: {
@@ -30,7 +30,7 @@ buildGo126Module (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpm_11
-      typescript
+      typescript_5
     ];
 
     sourceRoot = "${finalAttrs.src.name}/web";
diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
index 059177ba9e35..b9e4d0f3fb49 100644
--- a/pkgs/by-name/sp/spectral-language-server/package.nix
+++ b/pkgs/by-name/sp/spectral-language-server/package.nix
@@ -5,7 +5,7 @@
   fetchYarnDeps,
   yarnConfigHook,
   fetchFromGitHub,
-  typescript,
+  typescript_5,
   jq,
   fetchpatch,
 }:
@@ -29,7 +29,7 @@ let
     };
 
     nativeBuildInputs = [
-      typescript
+      typescript_5
       jq
       yarnConfigHook
     ];
diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index fb28a4b024d6..b47d8105e6ce 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -21,7 +21,7 @@
   rustc,
   rustPlatform,
   stdenv,
-  typescript,
+  typescript_5,
   webkitgtk_4_1,
   writableTmpDirAsHomeHook,
 }:
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     rustc
     rustPlatform.cargoSetupHook
-    typescript
+    typescript_5
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
index 48451755bf57..8a6429ffa84e 100644
--- a/pkgs/by-name/ty/typescript-language-server/package.nix
+++ b/pkgs/by-name/ty/typescript-language-server/package.nix
@@ -10,7 +10,7 @@
   replaceVars,
   yarn,
   testers,
-  typescript,
+  typescript_5,
   nix-update-script,
 }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./default-fallbackTsserverPath.diff {
-      typescript = "${typescript}/lib/node_modules/typescript/lib/tsserver.js";
+      typescript = "${typescript_5}/lib/node_modules/typescript/lib/tsserver.js";
     })
   ];
 
diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
index 7a7cebe208aa..4bc31f06e332 100644
--- a/pkgs/by-name/vs/vscode-html-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   nodejs,
-  typescript,
+  typescript_5,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -26,11 +26,11 @@ buildNpmPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    typescript
+    typescript_5
   ];
 
   preBuild = ''
-    ln -s ${typescript}/lib/node_modules/typescript node_modules/typescript
+    ln -s ${typescript_5}/lib/node_modules/typescript node_modules/typescript
   '';
 
   buildPhase = ''
@@ -46,7 +46,7 @@ buildNpmPackage (finalAttrs: {
   dontNpmBuild = true;
 
   postInstall = ''
-    ln -s ${typescript}/lib/node_modules/typescript \
+    ln -s ${typescript_5}/lib/node_modules/typescript \
       $out/lib/node_modules/vscode-html-languageserver/node_modules/typescript
 
     makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-html-languageserver \
diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
index fd52e1e3703e..9fb893fc0af4 100644
--- a/pkgs/by-name/yc/ycmd/package.nix
+++ b/pkgs/by-name/yc/ycmd/package.nix
@@ -12,7 +12,7 @@
   withRustAnalyzer ? true,
   rust-analyzer,
   withTypescript ? true,
-  typescript,
+  typescript_5,
   abseil-cpp,
   boost,
   llvmPackages,
@@ -110,7 +110,7 @@ stdenv.mkDerivation {
   ''
   + lib.optionalString withTypescript ''
     TARGET=$out/lib/ycmd/third_party/tsserver
-    ln -sf ${typescript} $TARGET
+    ln -sf ${typescript_5} $TARGET
   '';
 
   # fixup the argv[0] and replace __file__ with the corresponding path so
diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 3e2ccf9b692e..d23566606675 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   glib,
   gjs,
-  typescript,
+  typescript_5,
   unstableGitUpdater,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     glib
     gjs
-    typescript
+    typescript_5
   ];
 
   buildInputs = [ gjs ];
