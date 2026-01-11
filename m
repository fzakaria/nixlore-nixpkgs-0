From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuitka: 2.8.10 -> 4.1.2
Date: Sun, 11 Jan 2026 10:17:26 +0000
Message-ID: <478976.patch.3ec65b00fd09@nixpkgs.nixlore.dev>
In-Reply-To: <478976@nixpkgs.nixlore.dev>
References: <478976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478976/commits/3ec65b00fd09cc7d618623212d7ddcd9fd8af9aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Nuitka/Nuitka/compare/2.8.10...4.1.2
---
 .../python-modules/nuitka/default.nix         | 50 +++++++++++++------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 268e825b5239..d35704c3dfd2 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -1,35 +1,52 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   isPyPy,
-  ordered-set,
-  python,
+  pythonAtLeast,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  appdirs,
+  jinja2,
+  pyyaml,
+  tqdm,
   zstandard,
-  wheel,
+
+  # tests
+  python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nuitka";
-  version = "2.8.10";
+  version = "4.1.2";
   pyproject = true;
+  __structuredAttrs = true;
+
+  disabled =
+    # Requires CPython
+    isPyPy
+    # Test failures
+    || (pythonAtLeast "3.14");
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
-    tag = version;
-    hash = "sha256-+CevWpYvqY3SX3/QE7SPlbsFtXkdlNTg9m91VtZCHvM=";
+    tag = finalAttrs.version;
+    hash = "sha256-vrXunbaSmiQDCG+9+xZuyod03pJAD3kJ2cdV/ac7CyQ=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
-    ordered-set
+    appdirs
+    jinja2
+    pyyaml
+    tqdm
     zstandard
   ];
 
@@ -43,14 +60,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "nuitka" ];
 
-  # Requires CPython
-  disabled = isPyPy;
-
   meta = {
     description = "Python compiler with full language support and CPython compatibility";
     license = lib.licenses.asl20;
     homepage = "https://nuitka.net/";
-    # never built on darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
+    downloadPage = "https://github.com/Nuitka/Nuitka";
+    changelog = "https://nuitka.net/changelog/Changelog.html";
+    badPlatforms = [
+      # never built on darwin since first introduction in nixpkgs
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
-}
+})
