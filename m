From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.amazon-ion: rec -> finalAttrs
Date: Sat, 29 Aug 2026 23:08:07 +0000
Message-ID: <557844.patch.5f64d97bc801@nixpkgs.nixlore.dev>
In-Reply-To: <557844@nixpkgs.nixlore.dev>
References: <557844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557844/commits/5f64d97bc801544f760498a1ada994594d777c27
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amazon-ion/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 643e06e4e2f9..280eb859455f 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -10,7 +10,7 @@
   tabulate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "amazon-ion";
   version = "0.14.6";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "amazon-ion";
     repo = "ion-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     # Test vectors require git submodule
     fetchSubmodules = true;
     leaveDotGit = true; # During ion-c submodule build git history/hash used to infer version
@@ -70,7 +70,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of Amazon Ion";
     homepage = "https://github.com/amazon-ion/ion-python";
-    changelog = "https://github.com/amazon-ion/ion-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/amazon-ion/ion-python/releases/tag/${finalAttrs.src.tag}";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryNativeCode
@@ -78,4 +78,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ terlar ];
   };
-}
+})
