From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cloudpickle: 3.1.2 -> 3.1.3
Date: Thu, 19 Nov 2026 14:59:16 +0000
Message-ID: <590487.patch.6b27c96fb625@nixpkgs.nixlore.dev>
In-Reply-To: <590487@nixpkgs.nixlore.dev>
References: <590487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590487/commits/6b27c96fb625388882346dfa88d818d772418129
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cloudpickle/default.nix    | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
index 9905acef56e2..b0f91484ca2a 100644
--- a/pkgs/development/python-modules/cloudpickle/default.nix
+++ b/pkgs/development/python-modules/cloudpickle/default.nix
@@ -7,37 +7,40 @@
   flit-core,
 
   # tests
+  psutil,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cloudpickle";
-  version = "3.1.2";
+  version = "3.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudpipe";
     repo = "cloudpickle";
-    tag = "v${version}";
-    hash = "sha256-BsCOEpNCNqq8PS+SdbzF1wq0LXEmtcHJs0pdt2qFw/w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3GEmsJ/tFaVCcXsldYrItZJ2gE7Z2tPYrzdk+zVzlnU=";
   };
 
   build-system = [ flit-core ];
 
+  # Needed to avoid "ModuleNotFoundError: No module named 'psutil'" in tests
+  # not using only pythonpath but appending it env["PYTHONPATH"]
+  postPatch = ''
+    substituteInPlace tests/testutils.py \
+      --replace-fail 'env["PYTHONPATH"] = pythonpath' 'env["PYTHONPATH"] = ":".join(filter(None, [pythonpath, env.get("PYTHONPATH")]))'
+  '';
+
   nativeCheckInputs = [
+    psutil
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "cloudpickle" ];
 
-  disabledTestPaths = [
-    # ModuleNotFoundError: No module named 'psutil'
-    # (because _make_cwd_env() overwrites $PYTHONPATH)
-    "tests/cloudpickle_test.py"
-  ];
-
   meta = {
-    changelog = "https://github.com/cloudpipe/cloudpickle/blob/${src.tag}/CHANGES.md";
+    changelog = "https://github.com/cloudpipe/cloudpickle/blob/v${finalAttrs.src.tag}/CHANGES.md";
     description = "Extended pickling support for Python objects";
     homepage = "https://github.com/cloudpipe/cloudpickle";
     license = lib.licenses.bsd3;
@@ -45,4 +48,4 @@ buildPythonPackage rec {
       lib.maintainers.Filippo-Galli
     ];
   };
-}
+})
