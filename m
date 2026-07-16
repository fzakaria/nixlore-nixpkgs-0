From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.fastdownload: cleanup, fix
Date: Thu, 16 Jul 2026 21:27:45 +0000
Message-ID: <542716.patch.6c47bd4d28b4@nixpkgs.nixlore.dev>
In-Reply-To: <542716@nixpkgs.nixlore.dev>
References: <542716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542716/commits/6c47bd4d28b4d15c11a94c6598139bf487b1e816
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastdownload/default.nix   | 36 ++++++++++++++-----
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fastdownload/default.nix b/pkgs/development/python-modules/fastdownload/default.nix
index 5f3b5a53a2b8..cc708867759f 100644
--- a/pkgs/development/python-modules/fastdownload/default.nix
+++ b/pkgs/development/python-modules/fastdownload/default.nix
@@ -2,33 +2,53 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   fastprogress,
   fastcore,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fastdownload";
   version = "0.0.7";
-  format = "setuptools";
+  pyproject = true;
+  __structuredAttrs = true;
 
+  # No tag for 0.0.7 on GitHub
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-IFB+246JQGofvXd15uKj2BpN1jPdUGsOnPDhYT6DHWo=";
   };
 
-  propagatedBuildInputs = [
+  # pkg_resources used to come with setuptools but was removed
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "from pkg_resources import parse_version" \
+        "from packaging.version import parse as parse_version"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     fastprogress
     fastcore
   ];
 
-  # no real tests
-  doCheck = false;
   pythonImportsCheck = [ "fastdownload" ];
 
+  # no tests
+  doCheck = false;
+
   meta = {
-    homepage = "https://github.com/fastai/fastdownload";
     description = "Easily download, verify, and extract archives";
+    homepage = "https://github.com/fastai/fastdownload";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rxiao ];
   };
-}
+})
