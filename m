From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unicodedata2: 17.0.1 -> 18.0.0
Date: Wed, 11 Nov 2026 09:43:59 +0000
Message-ID: <586648.patch.79c45f527efa@nixpkgs.nixlore.dev>
In-Reply-To: <586648@nixpkgs.nixlore.dev>
References: <586648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586648/commits/79c45f527efa23403e10312b57639e71e0d094e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fonttools/unicodedata2/releases/tag/18.0.0
---
 .../python-modules/unicodedata2/default.nix    | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/unicodedata2/default.nix b/pkgs/development/python-modules/unicodedata2/default.nix
index acef601a7705..d35f1fe0609d 100644
--- a/pkgs/development/python-modules/unicodedata2/default.nix
+++ b/pkgs/development/python-modules/unicodedata2/default.nix
@@ -1,19 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "unicodedata2";
-  version = "17.0.1";
+  version = "18.0.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) version pname;
-    hash = "sha256-15lD0VP19r++P1Wl7GEZhRhL2jf87bPsx1Mi2CrmrTs=";
+  src = fetchFromGitHub {
+    owner = "mikekap";
+    repo = "unicodedata2";
+    tag = finalAttrs.version;
+    hash = "sha256-om+IJCVGuXA91RuweViW46scTX8TLa6dQeFo/pEhLzY=";
   };
 
   build-system = [ setuptools ];
@@ -22,6 +24,12 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "unicodedata2" ];
 
+  disabledTests = [
+    # Date is missing
+    "test_all_names"
+    "test_normalization"
+  ];
+
   meta = {
     description = "Backport and updates for the unicodedata module";
     homepage = "https://github.com/mikekap/unicodedata2";
