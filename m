From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: refactor to buildComposerProject2
Date: Tue, 10 Feb 2026 14:39:02 +0000
Message-ID: <489105.patch.5f6684685695@nixpkgs.nixlore.dev>
In-Reply-To: <489105@nixpkgs.nixlore.dev>
References: <489105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489105/commits/5f66846856954ee66d1cbdb5488392df97c4d8c7
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii/package.nix | 34 +++++++++----------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index f6eb5bab450d..4674371bc853 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
   fetchFromGitHub,
-  stdenvNoCC,
-  nodejs,
   fetchNpmDeps,
+  nodejs,
   buildPackages,
   php84,
   nixosTests,
@@ -11,7 +10,7 @@
   dataDir ? "/var/lib/firefly-iii",
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+php84.buildComposerProject2 (finalAttrs: {
   pname = "firefly-iii";
   version = "6.4.14";
 
@@ -22,34 +21,33 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-hXqLy0i1q2RRx0yg67zOPZPxEQ2c+VsFp90LFIXOE2w=";
   };
 
-  buildInputs = [ php84 ];
+  vendorHash = "sha256-fLL0FAhd8r2igiZZ+wb1gse+vembHS6rzUnKe9LXXmI=";
 
   nativeBuildInputs = [
     nodejs
     nodejs.python
     buildPackages.npmHooks.npmConfigHook
-    php84.packages.composer
-    php84.composerHooks2.composerInstallHook
   ];
 
-  composerVendor = php84.mkComposerVendor {
-    inherit (finalAttrs) pname src version;
-    composerStrictValidation = true;
-    strictDeps = true;
-    vendorHash = "sha256-fLL0FAhd8r2igiZZ+wb1gse+vembHS6rzUnKe9LXXmI=";
-  };
-
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-npm-deps";
     hash = "sha256-kmYxC5+Vi/wCP/mT4n7JtxbzW4nVHOsA4xFpNMn0Li8=";
   };
 
-  preInstall = ''
+  postBuild = ''
     npm run prod --workspace=v1
     npm run build --workspace=v2
   '';
 
+  postInstall = ''
+    chmod -R u+w $out/share
+    mv $out/share/php/firefly-iii/* $out/
+    rm -R $out/share $out/storage $out/bootstrap/cache $out/node_modules
+    ln -s ${dataDir}/storage $out/storage
+    ln -s ${dataDir}/cache $out/bootstrap/cache
+  '';
+
   passthru = {
     phpPackage = php84;
     tests = nixosTests.firefly-iii;
@@ -61,14 +59,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     };
   };
 
-  postInstall = ''
-    chmod -R u+w $out/share
-    mv $out/share/php/firefly-iii/* $out/
-    rm -R $out/share $out/storage $out/bootstrap/cache $out/node_modules
-    ln -s ${dataDir}/storage $out/storage
-    ln -s ${dataDir}/cache $out/bootstrap/cache
-  '';
-
   meta = {
     changelog = "https://github.com/firefly-iii/firefly-iii/releases/tag/v${finalAttrs.version}";
     description = "Firefly III: a personal finances manager";
