From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] fresh-editor: 0.1.77 -> 0.1.86
Date: Tue, 03 Mar 2026 06:37:38 +0000
Message-ID: <496105.patch.8aa1b358ecf4@nixpkgs.nixlore.dev>
In-Reply-To: <496105@nixpkgs.nixlore.dev>
References: <496105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496105/commits/8aa1b358ecf4e586b00ab914b4762b153c098f06
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d6a0197d6e0f90fce6df92ae73198b64b4d64e4)
---
 pkgs/by-name/fr/fresh-editor/package.nix | 35 ++++++++++++++----------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index 697c6035bd16..2da138e64ed7 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -8,21 +8,20 @@
   gitMinimal,
   deno,
   nix-update-script,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fresh";
-  version = "0.1.77";
+  version = "0.1.86";
 
   src = fetchFromGitHub {
     owner = "sinelaw";
     repo = "fresh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+ESguKlMUB2gm9zNee35wKdZmKLhLcPFa3Z7n4KNpVQ=";
+    hash = "sha256-o67oowSU1V9Cy2RvLEaZ5J3CPX2kD7qByDOc+8gpDq8=";
   };
 
-  cargoHash = "sha256-MrFVolkqGRESPNPsQPDZGvHNVYyB9+ok4GANgIfBbZU=";
-
-  passthru.updateScript = nix-update-script { };
+  cargoHash = "sha256-I78sdf/p5TZZufMZF8rETRb91veklwNHHByHF1WbLgk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -31,34 +30,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
     openssl
   ];
 
+  # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
+  # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
+  env.RUSTY_V8_ARCHIVE = deno.librusty_v8;
+
+  preBuild = ''
+    mkdir -p $out/share/fresh-editor/plugins/
+  '';
+
+  postInstall = ''
+    rm -rf $out/bin/fresh.dSYM
+  '';
+
   # Tests create a local http server to check update functionality
   __darwinAllowLocalNetworking = true;
 
   # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
   checkFlags = [
     "--skip=e2e::"
+    "--skip=services::plugins::embedded::tests::test_extract_plugins"
   ];
   cargoTestFlags = [
     "--lib"
     "--bins"
   ];
 
-  # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
-  # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
-  env.RUSTY_V8_ARCHIVE = deno.librusty_v8;
-  preBuild = ''
-    mkdir -p $out/share/fresh-editor/plugins/
-  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-  postInstall = ''
-    rm -rf $out/bin/fresh.dSYM
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Terminal-based text editor with LSP support and TypeScript plugins";
