From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlpage: 0.45.0 -> 0.47.0
Date: Mon, 05 Oct 2026 12:40:09 +0000
Message-ID: <570500.patch.6cdcacfec71e@nixpkgs.nixlore.dev>
In-Reply-To: <570500@nixpkgs.nixlore.dev>
References: <570500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570500/commits/6cdcacfec71ef21b85018273c26912ecbf4fba8e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/sqlpage/SQLPage/blob/0.47.0/CHANGELOG.md

diff: https://github.com/sqlpage/SQLPage/compare/v0.45.0...0.47.0
---
 pkgs/by-name/sq/sqlpage/package.nix | 85 +++++++----------------------
 1 file changed, 21 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index 5f5db30a4d5d..e8a52389a287 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -1,84 +1,43 @@
 {
-  lib,
-  rustPlatform,
   fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nodejs,
+  npmHooks,
   pkg-config,
+  rustPlatform,
   sqlite,
   unixodbc,
   zstd,
-  fetchurl,
 }:
 
-let
-  apexcharts = {
-    url = "https://cdn.jsdelivr.net/npm/apexcharts@5.13.0/dist/apexcharts.min.js";
-    hash = "sha256-DgRUn+X1cxT0z5O+QcrX48NuVrY1KhoCmHPvVZAvS8k=";
-  };
-  tablerCss = {
-    url = "https://cdn.jsdelivr.net/npm/@tabler/core@1.4.0/dist/css/tabler.min.css";
-    hash = "sha256-fvdQvRBUamldCxJ2etgEi9jz7F3n2u+xBn+dDao9HJo=";
-  };
-  tomSelectCss = {
-    url = "https://cdn.jsdelivr.net/npm/tom-select@2.6.1/dist/css/tom-select.bootstrap5.css";
-    hash = "sha256-vW5UjM/Ka9/jIY8I5s5KcudaTRWh/cCGE1ZUsrJvlI0=";
-  };
-  tablerVendorsCss = {
-    url = "https://cdn.jsdelivr.net/npm/@tabler/core@1.4.0/dist/css/tabler-vendors.min.css";
-    hash = "sha256-/VPz9GtiH1Es1KGLY706UIayEEgG93B6aIBa3WzwKYc=";
-  };
-  tablerJs = {
-    url = "https://cdn.jsdelivr.net/npm/@tabler/core@1.4.0/dist/js/tabler.min.js";
-    hash = "sha256-tgx2Fg6XYkV027jPEKvmrummSTtgCW/fwV3R3SvZnrk=";
-  };
-  tablerIcons = {
-    url = "https://cdn.jsdelivr.net/npm/@tabler/icons-sprite@3.44.0/dist/tabler-sprite.svg";
-    hash = "sha256-aHeH8IGC75mepyW2gj/aYrW7LCEtjobwxvGnVp5j3Uc=";
-  };
-  tomselect = {
-    url = "https://cdn.jsdelivr.net/npm/tom-select@2.6.1/dist/js/tom-select.popular.min.js";
-    hash = "sha256-KmjMBvL4Ni3AYc9OCi9xSEuamESyLEBL4B2gzFrWPGE=";
-  };
-in
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sqlpage";
-  version = "0.45.0";
+  version = "0.47.0";
 
   src = fetchFromGitHub {
     owner = "sqlpage";
     repo = "SQLpage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vHTzF9CK5BjV9iPvwVsj1jNElaBGsAim3Ia2WcSzDMM=";
+    hash = "sha256-RK0k0lhXagGR79FFgsH2+p58ydaMYD2yhpEKIFZQ00A=";
   };
 
-  postPatch = ''
-    substituteInPlace sqlpage/apexcharts.js \
-      --replace-fail '/* !include ${apexcharts.url} */' \
-      "$(cat ${fetchurl apexcharts})"
-    substituteInPlace sqlpage/sqlpage.css \
-      --replace-fail '/* !include ${tablerCss.url} */' \
-      "$(cat ${fetchurl tablerCss})" \
-      --replace-fail '/* !include ${tablerVendorsCss.url} */' \
-      "$(cat ${fetchurl tablerVendorsCss})" \
-      --replace-fail '/* !include ${tomSelectCss.url} */' \
-      "$(cat ${fetchurl tomSelectCss})"
-    substituteInPlace sqlpage/sqlpage.js \
-      --replace-fail '/* !include ${tablerJs.url} */' \
-      "$(cat ${fetchurl tablerJs})"
-    substituteInPlace sqlpage/tabler-icons.svg \
-      --replace-fail '/* !include ${tablerIcons.url} */' \
-      "$(cat ${fetchurl tablerIcons})"
-    substituteInPlace sqlpage/tomselect.js \
-      --replace-fail '/* !include ${tomselect.url} */' \
-      "$(cat ${fetchurl tomselect})"
-    substituteInPlace build.rs \
-      --replace-fail "${tablerIcons.url}" "${fetchurl tablerIcons}" \
-      --replace-fail "copy_url_to_opened_file(&client, sprite_url, &mut sprite_content).await;" "sprite_content = std::fs::read(sprite_url).unwrap();"
-  '';
+  cargoHash = "sha256-+RMLsR7fR7K1YZSVN3VmLQUt8RLrFczRt574yvuFQcs=";
 
-  cargoHash = "sha256-ZT1le+YtArIebctgIZFUPk3AKPCDug8R2+dJjZiw028=";
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-bp8+lP7cUAWf/4EieiwEryFbIBmO0AxXJvHfABruj6g=";
+  };
 
-  nativeBuildInputs = [ pkg-config ];
+  preBuild = ''
+    npm run build
+  '';
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
 
   buildInputs = [
     sqlite
@@ -88,8 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
-  __darwinAllowLocalNetworking = true;
-
   meta = {
     description = "SQL-only webapp builder, empowering data analysts to build websites and applications quickly";
     downloadPage = "https://github.com/sqlpage/SQLpage";
