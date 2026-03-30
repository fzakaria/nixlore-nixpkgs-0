From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/76] python3Packages.pylutron: 0.2.18 -> 0.4.0
Date: Mon, 30 Mar 2026 05:26:34 +0000
Message-ID: <504899.patch.f0268f78bcd3@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/f0268f78bcd3098d5e8173e4aa0289703e6c0035
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thecynic/pylutron/compare/0.2.18...0.4.0

Changelog: https://github.com/thecynic/pylutron/releases/tag/0.4.0
---
 .../python-modules/pylutron/default.nix       | 37 +++++++++++++------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pylutron/default.nix b/pkgs/development/python-modules/pylutron/default.nix
index c7403648fd3d..dda87c6d23f2 100644
--- a/pkgs/development/python-modules/pylutron/default.nix
+++ b/pkgs/development/python-modules/pylutron/default.nix
@@ -1,35 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pytestCheckHook,
   setuptools,
+  telnetlib3,
 }:
 
 buildPythonPackage rec {
   pname = "pylutron";
-  version = "0.2.18";
+  version = "0.4.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-7ZnNfa4POUTMi9sDGMyR6gu9Xpg+j/JmyWVnBBSnRSE=";
+  src = fetchFromGitHub {
+    owner = "thecynic";
+    repo = "pylutron";
+    tag = version;
+    hash = "sha256-y5RDwlIxmwzKihTDFZKoOJL+TPJbY05MKPUMs2hBWiw=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail TEMPLATE_VERSION ${version}
+  '';
+
   build-system = [ setuptools ];
 
-  # Project has no tests
-  doCheck = false;
+  dependencies = [
+    telnetlib3
+  ];
 
   pythonImportsCheck = [ "pylutron" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests"
+  ];
+
   meta = {
     description = "Python library for controlling a Lutron RadioRA 2 system";
     homepage = "https://github.com/thecynic/pylutron";
     changelog = "https://github.com/thecynic/pylutron/releases/tag/${version}";
-    license = with lib.licenses; [
-      mit
-      psfl
-    ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
