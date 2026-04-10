From: "haoxian" <haoxianhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cc-switch: fix nixpkgs CI
Date: Fri, 10 Apr 2026 07:48:20 +0000
Message-ID: <508555.patch.9f1de8e54c71@nixpkgs.nixlore.dev>
In-Reply-To: <508555@nixpkgs.nixlore.dev>
References: <508555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508555/commits/9f1de8e54c71bc8f31a7b9df2fa7fa5f99d07013
X-GitHub-Login: haoxianhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index e31c1c3c94f3..4b916d1af356 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage rec {
   pname = "cc-switch";
   version = "5.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "saladday";
     repo = "cc-switch-cli";
@@ -17,9 +19,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoLock = {
-    lockFile = "${src}/src-tauri/Cargo.lock";
-  };
+  cargoHash = "sha256-+I01hJIg7aG7dwDsXa1fpUWjl3xch2Nnx4ROAtPDV3Y=";
 
   preCheck = ''
     export HOME="$TMPDIR/home"
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage rec {
     export CC_SWITCH_TEST_HOME="$HOME"
     export HOSTNAME="cc-switch-nix"
   '';
+
   # install_script tests spawn runtime-generated helper scripts with a hard-coded
   # /usr/bin/env shebang, which is unavailable in pure Nix sandboxes.
   checkFlags = [
