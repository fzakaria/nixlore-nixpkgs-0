From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.sqlmodel: 0.0.24 -> 0.0.31
Date: Wed, 31 Dec 2025 11:12:39 +0000
Message-ID: <475566.patch.4d57d86f27a2@nixpkgs.nixlore.dev>
In-Reply-To: <475566@nixpkgs.nixlore.dev>
References: <475566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475566/commits/4d57d86f27a2da5c06d5c4ef54eded992a89a7c4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlmodel/default.nix       | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 29c948ff476d..28674628e41e 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -6,38 +6,24 @@
   dirty-equals,
   fastapi,
   fetchFromGitHub,
-  fetchpatch,
   pdm-backend,
   pydantic,
-  pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   sqlalchemy,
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
@@ -50,17 +36,11 @@ buildPythonPackage rec {
     jinja2
     dirty-equals
     fastapi
-    pytest-asyncio
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "sqlmodel" ];
 
-  disabledTests = [
-    # AssertionError: assert 'enum_field VARCHAR(1)
-    "test_sqlite_ddl_sql"
-  ];
-
   disabledTestPaths = [
     # Coverage
     "docs_src/tutorial/"
