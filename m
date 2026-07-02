From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchsummary: cleanup, add missing dependencies
Date: Thu, 02 Jul 2026 07:56:30 +0000
Message-ID: <537714.patch.e59c0bb38bfd@nixpkgs.nixlore.dev>
In-Reply-To: <537714@nixpkgs.nixlore.dev>
References: <537714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537714/commits/e59c0bb38bfdfa60c033824876c62780287cda57
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchsummary/default.nix          | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchsummary/default.nix b/pkgs/development/python-modules/torchsummary/default.nix
index a3465370d5e2..7c0c4c583363 100644
--- a/pkgs/development/python-modules/torchsummary/default.nix
+++ b/pkgs/development/python-modules/torchsummary/default.nix
@@ -2,7 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  numpy,
   torch,
 }:
 
@@ -10,7 +15,9 @@ buildPythonPackage (finalAttrs: {
   pname = "torchsummary";
   version = "1.5.1";
   pyproject = true;
+  __structuredAttrs = true;
 
+  # No tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-mBv2ieIuDPf5XHRgAvIKJK0mqmudhhE0oUvGzpIjBZA=";
@@ -18,7 +25,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  dependencies = [ torch ];
+  dependencies = [
+    numpy
+    torch
+  ];
 
   # no tests in pypi tarball
   doCheck = false;
