From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinyio: 0.3.0 -> 0.4.0
Date: Sat, 21 Mar 2026 23:13:31 +0000
Message-ID: <502059.patch.bd63dd5d7ee4@nixpkgs.nixlore.dev>
In-Reply-To: <502059@nixpkgs.nixlore.dev>
References: <502059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502059/commits/bd63dd5d7ee4e5955a7473eb30b105c2d4fb808b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyio/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tinyio/default.nix b/pkgs/development/python-modules/tinyio/default.nix
index 13f887fdf00d..17f65f9e691a 100644
--- a/pkgs/development/python-modules/tinyio/default.nix
+++ b/pkgs/development/python-modules/tinyio/default.nix
@@ -12,16 +12,16 @@
   trio,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tinyio";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "tinyio";
-    tag = "v${version}";
-    hash = "sha256-zAmsUe1fQeTxv0U++lU6abaP8YQMLlF3rkI7eyhTK0I=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a1EbgFcyWz0aihX16ZQbcAwKKneUe+b8qV0cHyMchVI=";
   };
 
   build-system = [
@@ -44,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Dead-simple event loop for Python";
     homepage = "https://github.com/patrick-kidger/tinyio";
-    changelog = "https://github.com/patrick-kidger/tinyio/releases/tag/${src.tag}";
+    changelog = "https://github.com/patrick-kidger/tinyio/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
