From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mlcroissant: 1.0.22 -> 1.1.0
Date: Mon, 20 Apr 2026 10:23:14 +0000
Message-ID: <511707.patch.5ccff4887c57@nixpkgs.nixlore.dev>
In-Reply-To: <511707@nixpkgs.nixlore.dev>
References: <511707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511707/commits/5ccff4887c57997784a94ca1aa4eedcaf8a67fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlcroissant/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mlcroissant/default.nix b/pkgs/development/python-modules/mlcroissant/default.nix
index b4512f183a16..04f1bdf2cd92 100644
--- a/pkgs/development/python-modules/mlcroissant/default.nix
+++ b/pkgs/development/python-modules/mlcroissant/default.nix
@@ -29,19 +29,20 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mlcroissant";
-  version = "1.0.22";
+  version = "1.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mlcommons";
     repo = "croissant";
-    tag = "v${version}";
-    hash = "sha256-uJOxKNrK3eN2wyPFEQr2J4+vZeSK1KPyFDag2jcyWZw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IaRlmNQjOSIT3/b6AM68eRmweZEI5yjo6I9ievQIIsE=";
   };
 
-  sourceRoot = "${src.name}/python/mlcroissant";
+  sourceRoot = "${finalAttrs.src.name}/python/mlcroissant";
 
   build-system = [
     setuptools
@@ -91,10 +92,10 @@ buildPythonPackage rec {
   meta = {
     description = "High-level format for machine learning datasets that brings together four rich layers";
     homepage = "https://github.com/mlcommons/croissant";
-    changelog = "https://github.com/mlcommons/croissant/releases/tag/${src.tag}";
+    changelog = "https://github.com/mlcommons/croissant/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.all;
     mainProgram = "mlcroissant";
   };
-}
+})
