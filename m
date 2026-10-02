From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wcwidth: 0.8.2 -> 0.9.2
Date: Fri, 02 Oct 2026 12:11:38 +0000
Message-ID: <569421.patch.bc640ae50856@nixpkgs.nixlore.dev>
In-Reply-To: <569421@nixpkgs.nixlore.dev>
References: <569421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569421/commits/bc640ae508564614e7c8397b583790b83c52ce72
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jquast/wcwidth/compare/0.8.2...0.9.2

Changelog: https://github.com/jquast/wcwidth/releases/tag/0.9.2
---
 .../python-modules/wcwidth/default.nix        | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wcwidth/default.nix b/pkgs/development/python-modules/wcwidth/default.nix
index df2870666854..a322354c5835 100644
--- a/pkgs/development/python-modules/wcwidth/default.nix
+++ b/pkgs/development/python-modules/wcwidth/default.nix
@@ -2,30 +2,41 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  hatchling,
+
+  # build-system
+  setuptools,
+
+  # tests
   pytest-cov-stub,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wcwidth";
-  version = "0.8.2";
+  version = "0.9.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jquast";
     repo = "wcwidth";
-    tag = version;
-    hash = "sha256-PMYGLqxbTYIE+2vn0wmaBB/y8lRs9AXX+rOPpYYXHSw=";
+    tag = finalAttrs.version;
+    hash = "sha256-rOT2cJDgzKSvx6iLXzBvtcttg8B7cUKBDQma14adCE4=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     pytest-cov-stub
     pytestCheckHook
   ];
 
+  # Otherwise tests import wcwidth from the sources instead of the installed files in $out.
+  #   AssertionError: C extension not loaded in extension mode
+  preCheck = ''
+    rm -rf wcwidth
+  '';
+
   pythonImportsCheck = [ "wcwidth" ];
 
   meta = {
@@ -37,8 +48,8 @@ buildPythonPackage rec {
       no 3rd-party dependencies.
     '';
     homepage = "https://github.com/jquast/wcwidth";
-    changelog = "https://github.com/jquast/wcwidth/releases/tag/${src.tag}";
+    changelog = "https://github.com/jquast/wcwidth/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
