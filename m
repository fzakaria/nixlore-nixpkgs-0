From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pygtfs: modernize
Date: Thu, 16 Apr 2026 15:28:27 +0000
Message-ID: <510632.patch.bd03622ca2cb@nixpkgs.nixlore.dev>
In-Reply-To: <510632@nixpkgs.nixlore.dev>
References: <510632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510632/commits/bd03622ca2cb74e46aeb0baf65716655dcc92eac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygtfs/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pygtfs/default.nix b/pkgs/development/python-modules/pygtfs/default.nix
index 27a46359d7ae..48ae9fda7f80 100644
--- a/pkgs/development/python-modules/pygtfs/default.nix
+++ b/pkgs/development/python-modules/pygtfs/default.nix
@@ -6,18 +6,17 @@
   pytz,
   setuptools,
   setuptools-scm,
-  six,
   sqlalchemy,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pygtfs";
   version = "0.1.11";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-NaSGjzBBFK3mqHibcKV2gQIQoWn+qZay7KJasjcwxW4=";
   };
 
@@ -29,20 +28,21 @@ buildPythonPackage rec {
   dependencies = [
     docopt
     pytz
-    six
     sqlalchemy
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
+
   enabledTestPaths = [ "pygtfs/test/test.py" ];
 
   pythonImportsCheck = [ "pygtfs" ];
 
   meta = {
     description = "Python module for GTFS";
-    mainProgram = "gtfs2db";
     homepage = "https://github.com/jarondl/pygtfs";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/jarondl/pygtfs/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "gtfs2db";
   };
-}
+})
