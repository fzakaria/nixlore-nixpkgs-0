From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-build-core: 1.0.2 -> 1.1.1
Date: Sun, 11 Oct 2026 12:06:31 +0000
Message-ID: <572785.patch.1d3b5fe8a957@nixpkgs.nixlore.dev>
In-Reply-To: <572785@nixpkgs.nixlore.dev>
References: <572785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572785/commits/1d3b5fe8a957517da822e1139dd70292ecae615b
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scikit-build/scikit-build-core/releases/tag/v1.1.1

Disable the new namespace-directory test, which assumes the Python cmake
package is absent even though it is included in nativeCheckInputs.

Assisted-by: Pi:gpt-6.1-sol
---
 .../python-modules/scikit-build-core/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index 0834e21b755f..c0c96c306772 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-build-core";
-  version = "1.0.2";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-build";
     repo = "scikit-build-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-skqX3+jS+lT0zfc5E4ssrZfoZkUrel9WD6a70OX1shg=";
+    hash = "sha256-Wk/F73JlZJhbkmfQXSMeoFBk4/4wckWHAzU4zrAPsvM=";
   };
 
   build-system = [
@@ -75,6 +75,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # wheel tags generated with wrong system name/version
     "test_wheel_tag"
+    # assumes the Python cmake package is not installed, but it is in nativeCheckInputs
+    "test_cmake_namespace_dir_is_not_a_module"
   ];
 
   disabledTestPaths = [
