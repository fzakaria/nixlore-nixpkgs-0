From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.aiosql: Enable PostgreSQL tests with pg8000 and psycopg
Date: Tue, 09 Dec 2025 11:31:40 +0000
Message-ID: <469261.patch.60481d51c37b@nixpkgs.nixlore.dev>
In-Reply-To: <469261@nixpkgs.nixlore.dev>
References: <469261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469261/commits/60481d51c37b899f9ded4d349850658f318f7e37
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, move pg8000 from propagatedBuildInputs to nativeCheckInputs. It is
just one of many supported backends, so it is an optional dependency.
---
 pkgs/development/python-modules/aiosql/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index 751a89329bd4..ea77af58e5da 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -3,7 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   pg8000,
+  psycopg,
   pytest-asyncio,
+  pytest-postgresql,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -38,10 +40,11 @@ buildPythonPackage rec {
     sphinxHook
   ];
 
-  propagatedBuildInputs = [ pg8000 ];
-
   nativeCheckInputs = [
+    pg8000
+    psycopg
     pytest-asyncio
+    pytest-postgresql
     pytestCheckHook
   ];
 
