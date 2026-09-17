From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] python3Packages.mindsdb-evaluator: relax pandas requirement
Date: Thu, 17 Sep 2026 21:42:26 +0000
Message-ID: <564353.patch.ac414bc6e47a@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/ac414bc6e47ae3a510a143b748cb9c62ab62a068
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mindsdb-evaluator/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mindsdb-evaluator/default.nix b/pkgs/development/python-modules/mindsdb-evaluator/default.nix
index b31f3bd509be..a62b762aea9e 100644
--- a/pkgs/development/python-modules/mindsdb-evaluator/default.nix
+++ b/pkgs/development/python-modules/mindsdb-evaluator/default.nix
@@ -11,15 +11,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mindsdb-evaluator";
   version = "0.0.21";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mindsdb";
     repo = "mindsdb_evaluator";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eUdGtHLbI6T7HsUqkVkTp040pbq7qVzgaldQxPAzjTc=";
   };
 
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "dataprep-ml"
     "numpy"
+    "pandas"
     "scikit-learn"
   ];
 
@@ -46,10 +48,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/mindsdb/mindsdb_evaluator/releases/tag/${src.tag}";
+    changelog = "https://github.com/mindsdb/mindsdb_evaluator/releases/tag/${finalAttrs.src.tag}";
     description = "Model evaluation for Machine Learning pipelines";
     homepage = "https://github.com/mindsdb/mindsdb_evaluator";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
