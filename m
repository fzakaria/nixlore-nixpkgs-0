From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.lightgbm: use finalAttrs
Date: Wed, 08 Apr 2026 15:27:40 +0000
Message-ID: <507972.patch.2fa06e7751f2@nixpkgs.nixlore.dev>
In-Reply-To: <507972@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972/commits/2fa06e7751f235ac10428167edc5caa3838bc1ba
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lightgbm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index c5ad41943771..a53f669d90a7 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -42,7 +42,7 @@
 assert gpuSupport -> !cudaSupport;
 assert cudaSupport -> !gpuSupport;
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   inherit (pkgs.lightgbm)
     pname
     version
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-yxxZcg61aTicC6dNFPUjUbVzr0ifIwAyocnzFPi6t/4=";
   };
 
@@ -123,11 +123,11 @@ buildPythonPackage rec {
   meta = {
     description = "Fast, distributed, high performance gradient boosting (GBDT, GBRT, GBM or MART) framework";
     homepage = "https://github.com/lightgbm-org/LightGBM";
-    changelog = "https://github.com/lightgbm-org/LightGBM/releases/tag/v${version}";
+    changelog = "https://github.com/lightgbm-org/LightGBM/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       flokli
       teh
     ];
   };
-}
+})
