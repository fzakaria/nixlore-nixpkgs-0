From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.setuptools-gettext: modernize
Date: Sat, 01 Nov 2025 07:20:05 +0000
Message-ID: <457473.patch.28cc69994a27@nixpkgs.nixlore.dev>
In-Reply-To: <457473@nixpkgs.nixlore.dev>
References: <457473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457473/commits/28cc69994a27e9226225a71bd39c9dffa5e65451
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools-gettext/default.nix    | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-gettext/default.nix b/pkgs/development/python-modules/setuptools-gettext/default.nix
index 9dfc1b986948..14af007c4045 100644
--- a/pkgs/development/python-modules/setuptools-gettext/default.nix
+++ b/pkgs/development/python-modules/setuptools-gettext/default.nix
@@ -2,11 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
-  setuptools,
-  tomli,
-  pytestCheckHook,
   gettext,
+  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -14,8 +12,6 @@ buildPythonPackage rec {
   version = "0.1.16";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "breezy-team";
     repo = "setuptools-gettext";
@@ -25,7 +21,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ setuptools ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+  dependencies = [ setuptools ];
 
   pythonImportsCheck = [ "setuptools_gettext" ];
 
@@ -35,7 +31,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/breezy-team/setuptools-gettext/releases/tag/v${version}";
+    changelog = "https://github.com/breezy-team/setuptools-gettext/releases/tag/${src.tag}";
     description = "Setuptools plugin for building mo files";
     homepage = "https://github.com/breezy-team/setuptools-gettext";
     license = lib.licenses.gpl2Plus;
