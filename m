From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.warp-lang: 1.10.0 -> 1.11.0
Date: Sat, 14 Feb 2026 19:07:17 +0000
Message-ID: <490474.patch.8b2b02ed35a2@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/8b2b02ed35a2f9889344206ee9ce7dd70aee52aa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/warp-lang/default.nix           | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index d9550d87bd0f..9271b6eb8001 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -39,13 +39,11 @@ let
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
   stdenv = throw "Use effectiveStdenv instead of stdenv directly, as it may be replaced by cudaPackages.backendStdenv";
 
-  version = "1.10.0";
-
   libmathdx = callPackage ./libmathdx.nix { };
 in
-buildPythonPackage.override { stdenv = effectiveStdenv; } {
+buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "warp-lang";
-  inherit version;
+  version = "1.11.0";
   pyproject = true;
 
   # TODO(@connorbaker): Some CUDA setup hook is failing when __structuredAttrs is false,
@@ -56,8 +54,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } {
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp";
-    tag = "v${version}";
-    hash = "sha256-9OEyYdVq+/SzxHfNT+sa/YeBKklaUfpKUiJZuiuzxhQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wV4F6E4l0lfPB8zk/XhmdMNk649j5aJelW/DVu2R5mM=";
   };
 
   patches = lib.optionals standaloneSupport [
@@ -314,9 +312,9 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } {
       JAX and Paddle.
     '';
     homepage = "https://github.com/NVIDIA/warp";
-    changelog = "https://github.com/NVIDIA/warp/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/NVIDIA/warp/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
     maintainers = with lib.maintainers; [ yzx9 ];
   };
-}
+})
