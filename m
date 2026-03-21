From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.logilab-common: 2.0.0 -> 2.1.0
Date: Sat, 21 Mar 2026 17:05:15 +0000
Message-ID: <501991.patch.2459db3762cb@nixpkgs.nixlore.dev>
In-Reply-To: <501991@nixpkgs.nixlore.dev>
References: <501991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501991/commits/2459db3762cb0cf95ea3b2ceb9feb9adfdf23592
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://forge.extranet.logilab.fr/open-source/logilab-common/-/blob/2.1.0/CHANGELOG.md
Diff: https://forge.extranet.logilab.fr/open-source/logilab-common/-/compare/2.0.0...2.1.0
---
 .../development/python-modules/logilab/common.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/logilab/common.nix b/pkgs/development/python-modules/logilab/common.nix
index 5ca97bffebe9..14cd73913c1e 100644
--- a/pkgs/development/python-modules/logilab/common.nix
+++ b/pkgs/development/python-modules/logilab/common.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   mypy-extensions,
   pytestCheckHook,
-  pythonAtLeast,
   pytz,
   setuptools,
   typing-extensions,
@@ -12,19 +11,15 @@
 
 buildPythonPackage rec {
   pname = "logilab-common";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ojvR2k3Wpj5Ej0OS57I4aFX/cGFVeL/PmT7riCTelws=";
+    pname = "logilab_common";
+    inherit version;
+    hash = "sha256-2GPHkd6gj85dPpMrrC8DwyK/wOuT1i1r+XTnZZ4r+34=";
   };
 
-  postPatch = lib.optionals (pythonAtLeast "3.12") ''
-    substituteInPlace logilab/common/testlib.py \
-      --replace-fail "_TextTestResult" "TextTestResult"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -45,7 +40,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python packages and modules used by Logilab";
     homepage = "https://logilab-common.readthedocs.io/";
-    changelog = "https://forge.extranet.logilab.fr/open-source/logilab-common/-/blob/branch/default/CHANGELOG.md";
+    changelog = "https://forge.extranet.logilab.fr/open-source/logilab-common/-/blob/${version}/CHANGELOG.md";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     mainProgram = "logilab-pytest";
