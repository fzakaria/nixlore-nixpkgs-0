From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-datemath: 3.0.3 -> 3.1.1
Date: Sun, 15 Nov 2026 10:32:13 +0000
Message-ID: <588539.patch.3a33b1f328a4@nixpkgs.nixlore.dev>
In-Reply-To: <588539@nixpkgs.nixlore.dev>
References: <588539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588539/commits/3a33b1f328a4bdf0180b908a98bd7895aaa80e08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nickmaccarthy/python-datemath/compare/v3.0.3...v3.1.1

Changelog: https://github.com/nickmaccarthy/python-datemath/blob/vv3.1.1/CHANGELOG.md
---
 .../python-modules/python-datemath/default.nix         | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-datemath/default.nix b/pkgs/development/python-modules/python-datemath/default.nix
index 513750e533de..333b6645e985 100644
--- a/pkgs/development/python-modules/python-datemath/default.nix
+++ b/pkgs/development/python-modules/python-datemath/default.nix
@@ -4,24 +4,24 @@
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
+  hatchling,
   pytestCheckHook,
   pytz,
-  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-datemath";
-  version = "3.0.3";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nickmaccarthy";
     repo = "python-datemath";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VwdY6Gmbmoy7EKZjUlWj56uSiE0OdegPiQv+rmigkq8=";
+    hash = "sha256-UmjcIA16WSACSDx4DlxFT8UxOIxcTMdHRMy6vfo9f5E=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ arrow ];
 
@@ -31,8 +31,6 @@ buildPythonPackage (finalAttrs: {
     pytz
   ];
 
-  enabledTestPaths = [ "tests.py" ];
-
   pythonImportsCheck = [ "datemath" ];
 
   disabledTests = [
