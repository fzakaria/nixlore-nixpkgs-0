From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] statix: use molybdenumsoftware fork
Date: Sun, 03 May 2026 06:23:49 +0000
Message-ID: <516044.patch.c0df7eb00fae@nixpkgs.nixlore.dev>
In-Reply-To: <516044@nixpkgs.nixlore.dev>
References: <516044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516044/commits/c0df7eb00fae6bd2f98a2934598ae57f51a32006
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/non-generated/statix/default.nix  | 15 +++++-----
 pkgs/by-name/st/statix/package.nix            | 28 ++++++-------------
 2 files changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/statix/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/statix/default.nix
index 62dd5e9b9bc0..2090ea8ccfe3 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/statix/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/statix/default.nix
@@ -2,14 +2,15 @@
   vimUtils,
   statix,
 }:
-vimUtils.buildVimPlugin rec {
-  inherit (statix) pname src meta;
-  version = "0.1.0";
-  postPatch = ''
-    # check that version is up to date
-    grep 'pname = "statix-vim"' -A 1 flake.nix \
-      | grep -F 'version = "${version}"'
+vimUtils.buildVimPlugin {
+  inherit (statix)
+    pname
+    src
+    meta
+    version
+    ;
 
+  postPatch = ''
     cd vim-plugin
     substituteInPlace ftplugin/nix.vim --replace-fail statix ${statix}/bin/statix
     substituteInPlace plugin/statix.vim --replace-fail statix ${statix}/bin/statix
diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index ed6e9d7963c2..0ed0cca76e2f 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -3,41 +3,31 @@
   rustPlatform,
   fetchFromGitHub,
   withJson ? true,
-  stdenv,
-  versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
-  # also update version of the vim plugin in
-  # pkgs/applications/editors/vim/plugins/overrides.nix
-  # the version can be found in flake.nix of the source code
-  version = "0.5.8";
+  version = "0-unstable-2026-05-03";
 
   src = fetchFromGitHub {
-    owner = "oppiliappan";
+    owner = "molybdenumsoftware";
     repo = "statix";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-bMs3XMiGP6sXCqdjna4xoV6CANOIWuISSzCaL5LYY4c=";
+    rev = "91e28aa76179b5769e8eff7ff4b09464d0913f27";
+    hash = "sha256-JDCJ8fgIs5ZdYygQxlR63H/V4VyfmVMR4FleWwAl+AM=";
   };
 
-  cargoHash = "sha256-Pi1q2qNLjQYr3Wla7rqrktNm0StszB2klcfzwAnF3tE=";
+  cargoHash = "sha256-lODAnIGw8MncMT5xicWORSbCChn2HQXENsOStJYHepQ=";
 
   buildFeatures = lib.optional withJson "json";
 
-  # tests are failing on darwin
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    version = "branch";
+  };
 
   meta = {
     description = "Lints and suggestions for the nix programming language";
-    homepage = "https://github.com/oppiliappan/statix";
+    homepage = "https://github.com/molybdenumsoftware/statix";
     license = lib.licenses.mit;
     mainProgram = "statix";
     maintainers = with lib.maintainers; [
