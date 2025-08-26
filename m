From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-inspect: 0.1.2 -> 0.1.2-unstable-2025-08-14
Date: Tue, 26 Aug 2025 06:30:03 +0000
Message-ID: <437030.patch.be5cd350e636@nixpkgs.nixlore.dev>
In-Reply-To: <437030@nixpkgs.nixlore.dev>
References: <437030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437030/commits/be5cd350e636a6f0600fad17d42da673ba8ca4d7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-inspect/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
index 7a28771e07a5..29729c2ac6df 100644
--- a/pkgs/by-name/ni/nix-inspect/package.nix
+++ b/pkgs/by-name/ni/nix-inspect/package.nix
@@ -9,21 +9,22 @@
   meson,
   ninja,
   stdenv,
-  fetchpatch,
+  fetchpatch2,
 }:
 let
+  nixComponents = nixVersions.nixComponents_2_30;
   src = fetchFromGitHub {
     owner = "bluskript";
     repo = "nix-inspect";
-    rev = "c55921e1d1cf980ff6351273fde6cedd5d8fa320";
-    hash = "sha256-Upz+fnWJjzt5WokjO/iaiPbqiwSrqpWjrpcFOqQ4p0E=";
+    rev = "2938c8e94acca6a7f1569f478cac6ddc4877558e";
+    hash = "sha256-ArwdTtlIje7yOTblkZs4aQ1+HBtEwJKkfKOiA9tY8nA=";
   };
 
   workerPackage = stdenv.mkDerivation {
     inherit src;
 
     pname = "nix-inspect-worker";
-    version = "0.1.2";
+    version = "0.1.2-unstable-2025-08-14";
     postPatch = ''
       cd worker
     '';
@@ -34,18 +35,22 @@ let
       pkg-config
     ];
 
-    # TODO: Remove this patch when this pull request is merged and released: https://github.com/bluskript/nix-inspect/pull/18
     patches = [
-      (fetchpatch {
-        url = "https://github.com/bluskript/nix-inspect/commit/e1e05883d42ce0c7029a3d69dce14ae9d057aae6.patch";
-        sha256 = "sha256-bHo+sRc9pICK0ccdiWLRNNvr8QjNCrlcwMvmUHznAtg=";
+      # Upgrade to Nix 2.30 - https://github.com/bluskript/nix-inspect/pull/25
+      (fetchpatch2 {
+        url = "https://github.com/bluskript/nix-inspect/commit/af4dd48d69f399c7b7e3f07d5268ade606a91f22.patch";
+        hash = "sha256-ipyT/zr+CEZi8EPk6Tw8V58ukUdmrtXRn+H32Y7Csuw=";
       })
     ];
 
     buildInputs = [
       boost
       nlohmann_json
-      nixVersions.nix_2_24.dev
+      nixComponents.nix-main
+      nixComponents.nix-store
+      nixComponents.nix-expr
+      nixComponents.nix-cmd
+      nixComponents.nix-flake
     ];
 
     mesonBuildType = "release";
