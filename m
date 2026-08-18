From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.pylint-celery: modernize
Date: Tue, 18 Aug 2026 19:11:19 +0000
Message-ID: <554025.patch.c243d959c21a@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/c243d959c21ad87682bdf232f7c8c1e5f55672dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylint-celery/default.nix  | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pylint-celery/default.nix b/pkgs/development/python-modules/pylint-celery/default.nix
index a111e8312592..68bb38737231 100644
--- a/pkgs/development/python-modules/pylint-celery/default.nix
+++ b/pkgs/development/python-modules/pylint-celery/default.nix
@@ -1,35 +1,39 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  isPy3k,
-  lib,
-
-  # pythonPackages
+  pylint,
   pylint-plugin-utils,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylint-celery";
   version = "0.3";
-  format = "setuptools";
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pylint-celery";
-    rev = version;
-    sha256 = "05fhwraq12c2724pn4py1bjzy5rmsrb1x68zck73nlp5icba6yap";
+    tag = finalAttrs.version;
+    hash = "sha256-V3mjFovlUjvOZB+ZHlbWNRf/5Qr+EnuJOIKJgFXm0BU=";
   };
 
-  propagatedBuildInputs = [ pylint-plugin-utils ];
+  build-system = [ setuptools ];
+
+  buildInputs = [ pylint ];
+
+  dependencies = [ pylint-plugin-utils ];
 
   # Testing requires a very old version of pylint, incompatible with other dependencies
   doCheck = false;
 
+  pythonImportsCheck = [ "pylint_celery" ];
+
   meta = {
     description = "Pylint plugin to analyze Celery applications";
     homepage = "https://github.com/PyCQA/pylint-celery";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
-}
+})
