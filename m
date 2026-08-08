From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beziers: fix pythonImportsCheck, use finalAttrs, tag
Date: Sat, 08 Aug 2026 22:58:26 +0000
Message-ID: <550631.patch.95f3ca0b8671@nixpkgs.nixlore.dev>
In-Reply-To: <550631@nixpkgs.nixlore.dev>
References: <550631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550631/commits/95f3ca0b8671e20b355361d7c844b23c268e7504
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pythonImportsCheckHook is automatically added via buildPythonPackage.
Also, pythonImportsCheckFlags is incorrect.
---
 pkgs/development/python-modules/beziers/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/beziers/default.nix b/pkgs/development/python-modules/beziers/default.nix
index 9a08cd67280b..4eb6e024799e 100644
--- a/pkgs/development/python-modules/beziers/default.nix
+++ b/pkgs/development/python-modules/beziers/default.nix
@@ -7,12 +7,11 @@
   matplotlib,
   pyclipper,
   pytestCheckHook,
-  pythonImportsCheckHook,
   setuptools,
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "beziers";
   version = "0.6.0";
   pyproject = true;
@@ -20,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "simoncozens";
     repo = "beziers.py";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-NjmWsRz/NPPwXPbiSaOeKJMrYmSyNTt5ikONyAljgvM=";
   };
 
@@ -37,7 +36,6 @@ buildPythonPackage rec {
     dotmap
     matplotlib
     pytestCheckHook
-    pythonImportsCheckHook
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -45,7 +43,7 @@ buildPythonPackage rec {
     "test_cubic_cubic"
   ];
 
-  pythonImportsCheckFlags = [ "beziers" ];
+  pythonImportsCheck = [ "beziers" ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
@@ -55,4 +53,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ danc86 ];
   };
-}
+})
