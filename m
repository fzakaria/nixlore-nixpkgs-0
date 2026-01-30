From: "dillon" <email@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabby: 0.28.0 -> 0.32.0
Date: Fri, 30 Jan 2026 14:58:35 +0000
Message-ID: <485360.patch.5525123be400@nixpkgs.nixlore.dev>
In-Reply-To: <485360@nixpkgs.nixlore.dev>
References: <485360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485360/commits/5525123be4005409e46f491d3a1dd86947c424ce
X-GitHub-Login: dillonfrederica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update version and hashes.
- Enable fetchSubmodules for llama-cpp-server support.
- Fix sandbox build by pre-fetching Swagger UI assets.
- Fix version metadata by injecting VERGEN_GIT_* environment variables.
---
 pkgs/by-name/ta/tabby/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 328af70e0ec9..2a17d8da067e 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -3,6 +3,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
   nix-update-script,
   stdenv,
 
@@ -32,7 +33,12 @@ let
   # https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/ollama/default.nix
 
   pname = "tabby";
-  version = "0.28.0";
+  version = "0.32.0";
+
+  swaggerUiSrc = fetchurl {
+    url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.17.14.zip";
+    hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
+  };
 
   availableAccelerations = flatten [
     (optional cudaSupport "cuda")
@@ -118,15 +124,21 @@ rustPlatform.buildRustPackage {
   inherit pname version;
   inherit featureDevice;
 
+  VERGEN_IDEMPOTENT = "true";
+  VERGEN_GIT_DESCRIBE = "v${version}";
+  VERGEN_GIT_SHA = "nix-package";
+  VERGEN_BUILD_TIMESTAMP = "1970-01-01T00:00:00Z";
+  VERGEN_GIT_SEMVER = "v${version}";
+
   src = fetchFromGitHub {
     owner = "TabbyML";
     repo = "tabby";
     tag = "v${version}";
-    hash = "sha256-cdY1/k7zZ4am6JP9ghnnJFHop/ZcnC/9alzd2MS8xqc=";
+    hash = "sha256-qcp0QKiF5Fldbc8SI3q0TWdbizVA5tppDfmM4OL7vh8=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-yEns0QAARmuV697/na08K8uwJWZihY3pMyCZcERDlFM=";
+  cargoHash = "sha256-/qo2MbtkIe4dXsvQPUT5n5O94/oAlQwAmR75tIEDnv8=";
 
   # Don't need to build llama-cpp-server (included in default build)
   # We also don't add CUDA features here since we're using the overridden llama-cpp package
@@ -143,6 +155,10 @@ rustPlatform.buildRustPackage {
   ];
   doInstallCheck = true;
 
+  preBuild = ''
+    export SWAGGER_UI_DOWNLOAD_URL="file://${swaggerUiSrc}"
+  '';
+
   nativeBuildInputs = [
     git
     pkg-config
