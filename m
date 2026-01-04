From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-admin: 0.15.1 -> 0.16.0
Date: Sun, 04 Jan 2026 10:01:26 +0000
Message-ID: <476807.patch.4cb98bf597a2@nixpkgs.nixlore.dev>
In-Reply-To: <476807@nixpkgs.nixlore.dev>
References: <476807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476807/commits/4cb98bf597a2bc02751151bb2ff552c59366aeba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jowilf/starlette-admin/compare/0.15.1...0.16.0

Changelog: https://jowilf.github.io/starlette-admin/changelog/
---
 .../starlette-admin/default.nix               | 38 +++++++++++++------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index ba2cf376223d..5c341d6d7a4a 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -3,15 +3,26 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
   hatchling,
+
+  # dependencies
+  jinja2,
+  python-multipart,
+  starlette,
+
+  # optional-dependencies
+  babel,
+
+  # tests
   aiosqlite,
   arrow,
-  babel,
   cacert,
   colour,
   fasteners,
   httpx,
-  jinja2,
   mongoengine,
   motor,
   passlib,
@@ -21,25 +32,23 @@
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  python-multipart,
   requests,
   sqlalchemy,
   sqlalchemy-file,
   sqlalchemy-utils,
   sqlmodel,
-  starlette,
 }:
 
 buildPythonPackage rec {
   pname = "starlette-admin";
-  version = "0.15.1";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "starlette-admin";
     tag = version;
-    hash = "sha256-yPePxdKrg41kycXl1fDKf1jWx0YD+K26w8z2LmQV0g0=";
+    hash = "sha256-JVvrfbyKillkx6fOx4DEbHZoHIPxF1Gn3HzkxyJc66o=";
   };
 
   build-system = [ hatchling ];
@@ -85,12 +94,17 @@ buildPythonPackage rec {
     export LOCAL_PATH="$PWD/.storage"
   '';
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # flaky, depends on test order
-    "test_ensuring_pk"
-    # flaky, of-by-one
-    "test_api"
-  ];
+  disabledTests =
+    lib.optionals (pythonAtLeast "3.14") [
+      # AssertionError: Regex pattern did not match
+      "test_not_supported_annotation"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # flaky, depends on test order
+      "test_ensuring_pk"
+      # flaky, of-by-one
+      "test_api"
+    ];
 
   disabledTestPaths = [
     # odmantic is not packaged
