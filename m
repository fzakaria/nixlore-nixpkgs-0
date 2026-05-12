From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.daqp: 0.7.2 -> 0.8.4
Date: Tue, 12 May 2026 18:15:53 +0000
Message-ID: <519501.patch.6e8f9504c9e2@nixpkgs.nixlore.dev>
In-Reply-To: <519501@nixpkgs.nixlore.dev>
References: <519501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519501/commits/6e8f9504c9e21cd5e236a26d309c719b44ee445a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darnstrom/daqp/compare/v0.7.2...v0.8.4
---
 .../python-modules/daqp/default.nix           | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index 76d5f5876a37..e0f4da194dac 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -5,28 +5,30 @@
   unittestCheckHook,
   cython,
   setuptools,
-  wheel,
   numpy,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "daqp";
-  version = "0.7.2";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
-    tag = "v${version}";
-    hash = "sha256-I+ObnFAAhRoYtPEDXGP6BI+Zk9CH5yU27JJ+tWbcACQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UakuHHsz4LXDfI7+VT5TO+jg90gpgu3lTJL8RGhtODQ=";
   };
 
-  sourceRoot = "${src.name}/interfaces/daqp-python";
-
+  # Don't try to `rmtree` to "Cleanup C-source"
+  # TODO: to update on next release, master already has `if daqp_src_exists:`
   postPatch = ''
-    sed -i 's|../../../daqp|../..|' setup.py
-    sed -i 's|if src_path and os.path.exists(src_path):|if False:|' setup.py
+    substituteInPlace setup.py --replace-fail \
+      "if src_path.exists():" \
+      "if False:"
   '';
 
+  sourceRoot = "${finalAttrs.src.name}/interfaces/daqp-python";
+
   nativeCheckInputs = [ unittestCheckHook ];
 
   unittestFlagsArray = [
@@ -37,13 +39,12 @@ buildPythonPackage rec {
     "-v"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     setuptools
-    wheel
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   pythonImportsCheck = [ "daqp" ];
 
@@ -53,4 +54,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ renesat ];
   };
-}
+})
