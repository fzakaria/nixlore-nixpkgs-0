From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wadler-lindig: 0.1.7 -> 0.1.8
Date: Fri, 06 Nov 2026 15:51:21 +0000
Message-ID: <584063.patch.45deedebcf09@nixpkgs.nixlore.dev>
In-Reply-To: <584063@nixpkgs.nixlore.dev>
References: <584063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584063/commits/45deedebcf0992c952393cdf8dceee438fef3890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wadler-lindig/default.nix     | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/wadler-lindig/default.nix b/pkgs/development/python-modules/wadler-lindig/default.nix
index 1b14de3ce55c..7a913dd09620 100644
--- a/pkgs/development/python-modules/wadler-lindig/default.nix
+++ b/pkgs/development/python-modules/wadler-lindig/default.nix
@@ -11,25 +11,23 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wadler-lindig";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "wadler_lindig";
-    tag = "v${version}";
-    hash = "sha256-qP826zdzR5BEQ8bGd45RFSLTH6Eal+b7UN+BW07/glo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YC42aXw6OilVKoecaa8Ztgk909ZaCcs5CuZQ1wtCon0=";
   };
 
   build-system = [
     hatchling
   ];
 
-  pythonImportsCheck = [
-    "wadler_lindig"
-  ];
+  pythonImportsCheck = [ "wadler_lindig" ];
 
   nativeCheckInputs = [
     numpy
@@ -39,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Wadler--Lindig pretty printer for Python";
     homepage = "https://github.com/patrick-kidger/wadler_lindig";
-    changelog = "https://github.com/patrick-kidger/wadler_lindig/releases/tag/${src.tag}";
+    changelog = "https://github.com/patrick-kidger/wadler_lindig/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
