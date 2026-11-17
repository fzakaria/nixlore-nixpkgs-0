From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuliprox: 3.2.0 -> 3.3.0
Date: Tue, 17 Nov 2026 08:58:41 +0000
Message-ID: <589407.patch.a40fc3f406b1@nixpkgs.nixlore.dev>
In-Reply-To: <589407@nixpkgs.nixlore.dev>
References: <589407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589407/commits/a40fc3f406b1cefb42429758df35e9f9570db6d3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/tu/tuliprox/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
index 8b611a37a333..9b494791409d 100644
--- a/pkgs/by-name/tu/tuliprox/package.nix
+++ b/pkgs/by-name/tu/tuliprox/package.nix
@@ -7,36 +7,40 @@
   ffmpeg,
   which,
   rustc,
-  wasm-bindgen-cli_0_2_105,
+  wasm-bindgen-cli_0_2_114,
   trunk,
   binaryen,
+  cacert,
   dart-sass,
   nixosTests,
   nix-update-script,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuliprox";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "euzu";
     repo = "tuliprox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G+bVKBAxviyJShq2BG4vjMiTzHhoYaiP6FXrSWeTvkU=";
+    hash = "sha256-0dVTW1PdN9wesbnN6sbB16328b0rYLhmmnqiov2lK3w=";
   };
 
   nativeBuildInputs = [
     pkg-config
     ffmpeg
     which
-    wasm-bindgen-cli_0_2_105
+    wasm-bindgen-cli_0_2_114
     trunk
     rustc.llvmPackages.lld
     binaryen
     dart-sass
   ];
 
+  buildInputs = [ zstd ];
+
   # Needed to get openssl-sys to use pkg-config.
   env = {
     OPENSSL_NO_VENDOR = 1;
@@ -44,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     OPENSSL_DIR = "${lib.getDev openssl}";
   };
 
-  cargoHash = "sha256-bDQ4pDDTINTgotTen1/SxOZBmkUmbmmwmR4/nSoSf/A=";
+  cargoHash = "sha256-Rgp8yM13XcGVvqvr2jf5eQnfX1jldr6MFfZZ19cGzxE=";
 
   cargoBuildFlags = "--package tuliprox";
 
@@ -56,14 +60,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     popd
   '';
 
-  # Tests don't compile in 3.2.0
-  doCheck = lib.versionAtLeast finalAttrs.version "3.2.1";
+  # reqwest needs CA certificates to build its clients
+  nativeCheckInputs = [ cacert ];
 
-  checkFlags = [
-    "--skip=processing::parser::xmltv::tests::normalize"
-    "--skip=processing::parser::xtream::tests::test_read_json_file_into_struct"
-    "--skip=repository::indexed_document::tests::test_read_xt"
-  ];
+  # Tests bind to and connect to localhost
+  __darwinAllowLocalNetworking = true;
 
   postInstall = ''
     cp -rf frontend/dist $out/web
