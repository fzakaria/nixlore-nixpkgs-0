From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] compare50: use pythonRemoveDeps
Date: Sun, 13 Sep 2026 10:39:15 +0000
Message-ID: <562849.patch.6957211e3d24@nixpkgs.nixlore.dev>
In-Reply-To: <562849@nixpkgs.nixlore.dev>
References: <562849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562849/commits/6957211e3d24d9924a9c22afe8536b289464cf18
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compare50/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/compare50/package.nix b/pkgs/by-name/co/compare50/package.nix
index a0b697dcd1f5..685018707c52 100644
--- a/pkgs/by-name/co/compare50/package.nix
+++ b/pkgs/by-name/co/compare50/package.nix
@@ -20,9 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace setup.py --replace-fail \
       'scripts=["bin/compare50"]' 'entry_points={"console_scripts": ["compare50=compare50.__main__:main"]}'
-    # auto included in current python version, no install needed
-    substituteInPlace setup.py --replace-fail \
-      'importlib' ' '
+
     # Fix "AttributeError: module 'importlib' has no attribute 'resources'"
     substituteInPlace compare50/passes.py \
       --replace-fail "import importlib" "import importlib, importlib.resources"
@@ -50,6 +48,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "termcolor"
   ];
 
+  # Safely strip out the obsolete `importlib` PyPI package
+  pythonRemoveDeps = [
+    "importlib"
+  ];
+
   pythonImportsCheck = [ "compare50" ];
 
   nativeCheckInputs = [ versionCheckHook ];
