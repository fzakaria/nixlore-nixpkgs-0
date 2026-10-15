From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlpage: 0.45.0 -> 0.46.3-unstable-2026-10-14
Date: Thu, 15 Oct 2026 20:44:13 +0000
Message-ID: <574592.patch.352bede73821@nixpkgs.nixlore.dev>
In-Reply-To: <574592@nixpkgs.nixlore.dev>
References: <574592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574592/commits/352bede73821324e19b667f367b3de2e7942a652
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code
---
 pkgs/by-name/sq/sqlpage/package.nix | 87 ++++++++---------------------
 1 file changed, 24 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index 7561403f309d..8be01434b4f2 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -2,83 +2,39 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
   pkg-config,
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
+  version = "0.46.3-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "sqlpage";
     repo = "SQLpage";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vHTzF9CK5BjV9iPvwVsj1jNElaBGsAim3Ia2WcSzDMM=";
+    rev = "362ce5977f87bf4d275920a5f069b3b496ee3f28";
+    hash = "sha256-7SV1/FKS82xko3DpjVdzKiBtw9hLlyPk96nylV9NaNw=";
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
+  cargoHash = "sha256-Ga6hr1YeFCrBsGq64z7yYHQP07boV7BsHqHxL5YSjfo=";
 
-  cargoHash = "sha256-ZT1le+YtArIebctgIZFUPk3AKPCDug8R2+dJjZiw028=";
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+    inherit (finalAttrs) src;
+    hash = "sha256-bp8+lP7cUAWf/4EieiwEryFbIBmO0AxXJvHfABruj6g=";
+  };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
 
   buildInputs = [
     sqlite
@@ -86,14 +42,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  preBuild = ''
+    npm run build
+  '';
+
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
   __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "SQL-only webapp builder, empowering data analysts to build websites and applications quickly";
-    homepage = "https://github.com/sqlpage/SQLpage";
-    changelog = "https://github.com/sqlpage/SQLpage/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://sql-page.com";
+    downloadPage = "https://github.com/sqlpage/SQLpage";
+    changelog = "https://github.com/sqlpage/SQLpage/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hythera ];
     mainProgram = "sqlpage";
