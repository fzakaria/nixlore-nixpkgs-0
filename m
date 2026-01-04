From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlmodel: 0.0.24 -> 0.0.31
Date: Sun, 04 Jan 2026 10:42:37 +0000
Message-ID: <476819.patch.f414ff52a53b@nixpkgs.nixlore.dev>
In-Reply-To: <476819@nixpkgs.nixlore.dev>
References: <476819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476819/commits/f414ff52a53b026baab8b898533892196d1e30d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tiangolo/sqlmodel/compare/0.0.24...0.0.31

Changelog: https://github.com/tiangolo/sqlmodel/releases/tag/0.0.31
---
 .../python-modules/sqlmodel/default.nix       | 33 ++++++++-----------
 1 file changed, 13 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 29c948ff476d..9b720daaac2f 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -1,43 +1,36 @@
 {
   lib,
   buildPythonPackage,
+
+  # build-system
+  pdm-backend,
+
+  # dependencies
+  pydantic,
+  sqlalchemy,
+
+  # tests
   black,
-  jinja2,
   dirty-equals,
   fastapi,
   fetchFromGitHub,
-  fetchpatch,
-  pdm-backend,
-  pydantic,
+  jinja2,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
-  sqlalchemy,
 }:
 
 buildPythonPackage rec {
   pname = "sqlmodel";
-  version = "0.0.24";
+  version = "0.0.31";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "tiangolo";
     repo = "sqlmodel";
     tag = version;
-    hash = "sha256-RKihR3UJLuBYSHK79pcxIx/hT0nCkqQO8zBrq4AWaYM=";
+    hash = "sha256-HJ8we0gYySagUvs7NEKcwe9l7KEcqmJ8+CTW/rjBdME=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/tiangolo/sqlmodel/pull/969
-      name = "passthru-environ-variables.patch";
-      url = "https://github.com/tiangolo/sqlmodel/pull/969/commits/42d33049e9e4182b78914ad41d1e3d30125126ba.patch";
-      hash = "sha256-dPuFCFUnmTpduxn45tE8XUP0Jlwjwmwe+zFaKSganOg=";
-    })
-  ];
-
   build-system = [ pdm-backend ];
 
   dependencies = [
@@ -47,9 +40,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     black
-    jinja2
     dirty-equals
     fastapi
+    jinja2
     pytest-asyncio
     pytestCheckHook
   ];
