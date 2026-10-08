From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golem: 1.1.0 -> 1.5.10
Date: Thu, 08 Oct 2026 11:12:48 +0000
Message-ID: <571685.patch.f8b04e1532a3@nixpkgs.nixlore.dev>
In-Reply-To: <571685@nixpkgs.nixlore.dev>
References: <571685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571685/commits/f8b04e1532a3b8b0d03281974d86c74608b1793b
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index 0ba5fff942db..c6adc6dd1dfb 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  writeShellScriptBin,
 
   # nativeBuildInputs
   pkg-config,
@@ -18,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "golem";
-  version = "1.1.0";
+  version = "1.5.10";
 
   src = fetchFromGitHub {
     owner = "golemcloud";
     repo = "golem";
     tag = "v${version}";
-    hash = "sha256-6AUUgXWlDaoI16p/Hrl115XMGYUIDD5YWHX6JfDk9SI=";
+    hash = "sha256-6a+OTIKDuo9ievCypGV/3jg4dNqMIHAC/EwYVTAaLUg=";
   };
 
   # Taker from https://github.com/golemcloud/golem/blob/v1.0.26/Makefile.toml#L399
@@ -32,10 +33,21 @@ rustPlatform.buildRustPackage rec {
     grep -rl --include 'Cargo.toml' '0\.0\.0' | xargs sed -i "s/0\.0\.0/${version}/g"
   '';
 
+  # shadow_rs (used by golem-common) shells out to `git describe` during
+  # build.rs execution. The unpacked archive has no .git directory, so
+  # provide a stub `git` that returns the current tag.
+  gitStub = writeShellScriptBin "git" ''
+    case "$1" in
+      describe) echo "v${version}"; exit 0 ;;
+    esac
+    exec /bin/git "$@"
+  '';
+
   nativeBuildInputs = [
     pkg-config
     protobuf
     rustPlatform.bindgenHook
+    gitStub
   ];
 
   buildInputs = [
@@ -43,16 +55,7 @@ rustPlatform.buildRustPackage rec {
     (lib.getDev openssl)
   ];
 
-  env = {
-    # Required for golem-wasm-rpc's build.rs to find the required protobuf files
-    # https://github.com/golemcloud/wasm-rpc/blob/v1.0.6/wasm-rpc/build.rs#L7
-    GOLEM_WASM_AST_ROOT = "../golem-wasm-ast-1.1.0";
-    # Required for golem-examples's build.rs to find the required Wasm Interface Type (WIT) files
-    # https://github.com/golemcloud/golem-examples/blob/v1.0.6/build.rs#L9
-    GOLEM_WIT_ROOT = "../golem-wit-1.1.0";
-  };
-
-  cargoHash = "sha256-zf/L7aNsfQXCdGpzvBZxgoatAGB92bvIuj59jANrXIc=";
+  cargoHash = "sha256-MmMaeRA+4W78UBtj0G3UW2IgLJW1R5FrrvyGqU/YoCc=";
 
   # Tests are failing in the sandbox because of some redis integration tests
   doCheck = false;
