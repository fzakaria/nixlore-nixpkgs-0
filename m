From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcli: 4.3.0 -> 4.4.0
Date: Wed, 07 Jan 2026 22:17:42 +0000
Message-ID: <477887.patch.46b950e14572@nixpkgs.nixlore.dev>
In-Reply-To: <477887@nixpkgs.nixlore.dev>
References: <477887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477887/commits/46b950e1457223ec3aed884f6fd8d4fc258e6069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dbcli/pgcli/raw/v4.4.0/changelog.rst
---
 pkgs/development/python-modules/pgcli/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
index d867cb4187a1..7821a0d96e76 100644
--- a/pkgs/development/python-modules/pgcli/default.nix
+++ b/pkgs/development/python-modules/pgcli/default.nix
@@ -16,6 +16,7 @@
   pendulum,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
   sshtunnel,
   mock,
   tzlocal,
@@ -25,15 +26,20 @@
 # integrating with ipython-sql
 buildPythonPackage rec {
   pname = "pgcli";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dlrhVQxVCKSB8Z8WqZcWwlP+ka+yVXl63S1jXaILau8=";
+    hash = "sha256-vV+NaK8o/WlVGjy0iihJytX2hUqkgCLp2YxiNtEJ7q4=";
   };
 
-  build-system = [ setuptools ];
+  pythonRelaxDeps = [ "click" ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     cli-helpers
@@ -57,8 +63,9 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # requires running postgres
+    # requires running postgres and postgresqlTestHook does not work
     "test_application_name_in_env"
+    "test_init_command_option"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_application_name_db_uri" ];
 
