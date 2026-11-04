From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyipopt: 1.6.1 -> 1.7.0
Date: Wed, 04 Nov 2026 15:25:24 +0000
Message-ID: <583208.patch.8704e9a6c8cf@nixpkgs.nixlore.dev>
In-Reply-To: <583208@nixpkgs.nixlore.dev>
References: <583208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583208/commits/8704e9a6c8cfef6efd6b6af5dc9a83b79444eeb6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mechmotum/cyipopt/compare/v1.6.1...v1.7.0

Changelog: https://github.com/mechmotum/cyipopt/blob/v1.7.0/CHANGELOG.rst
---
 .../python-modules/cyipopt/default.nix         | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
index 45dd1a6f48cf..65223bf93c1f 100644
--- a/pkgs/development/python-modules/cyipopt/default.nix
+++ b/pkgs/development/python-modules/cyipopt/default.nix
@@ -7,19 +7,20 @@
   numpy,
   pkg-config,
   pytestCheckHook,
+  python,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cyipopt";
-  version = "1.6.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mechmotum";
     repo = "cyipopt";
-    tag = "v${version}";
-    hash = "sha256-feGGAwhNw+xZrSsag2W5nruQWAC6NP9k4F0X9EjaRTg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qHOI4Bpjlz26FnqI2MOOCcKgD8FtocScLYGdXvc5zNU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -38,11 +39,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cyipopt" ];
 
+  # fix ModuleNotFoundError: No module named 'cyipopt.ipopt_wrapper'
+  preInstallCheck = ''
+    cp $out/${python.sitePackages}/cyipopt/ipopt_wrapper* cyipopt/
+  '';
+
   meta = {
     description = "Cython interface for the interior point optimizer IPOPT";
     homepage = "https://github.com/mechmotum/cyipopt";
-    changelog = "https://github.com/mechmotum/cyipopt/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/mechmotum/cyipopt/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.epl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
