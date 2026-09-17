From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] python3Packages.recordlinkage: relax pandas dependency, modernize
Date: Thu, 17 Sep 2026 21:42:25 +0000
Message-ID: <564353.patch.987a944a9fce@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/987a944a9fce8db78f8e6b29bd6acfe519c0fde7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recordlinkage/default.nix    | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/recordlinkage/default.nix b/pkgs/development/python-modules/recordlinkage/default.nix
index 2264fcec82f3..33986bb4e4d5 100644
--- a/pkgs/development/python-modules/recordlinkage/default.nix
+++ b/pkgs/development/python-modules/recordlinkage/default.nix
@@ -18,23 +18,28 @@
   wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "recordlinkage";
   version = "0.16";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-7NoMEN/xOLFwaBXeMysShfZwrn6MzpJZYhNQHVieaqQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
     wheel
   ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "pandas"
+  ];
+
+  dependencies = [
     pyarrow
     jellyfish
     numpy
@@ -56,8 +61,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to link records in or between data sources";
     homepage = "https://recordlinkage.readthedocs.io/";
-    changelog = "https://github.com/J535D165/recordlinkage/releases/tag/v${version}";
+    changelog = "https://github.com/J535D165/recordlinkage/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
