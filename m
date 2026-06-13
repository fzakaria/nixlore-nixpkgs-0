From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.psycopg: use finalAttrs
Date: Sat, 13 Jun 2026 11:10:49 +0000
Message-ID: <531328.patch.f83408362cc7@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328/commits/f83408362cc77ccdaecc3ee85f21c7496ab288c6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed in the next commit.
---
 pkgs/development/python-modules/psycopg/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index cd9a4d7d6c05..50cfe766cdb7 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -117,7 +117,7 @@ let
   };
 in
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   inherit
     pname
     version
@@ -171,12 +171,12 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     anyio
     pproxy
+    psycopg-c
+    psycopg-pool
     pytestCheckHook
     postgresql
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux postgresqlTestHook
-  ++ optional-dependencies.c
-  ++ optional-dependencies.pool;
+  ++ lib.optional stdenv.hostPlatform.isLinux postgresqlTestHook;
 
   env = {
     # Introduce this file necessary for the docs build via environment var
@@ -240,4 +240,4 @@ buildPythonPackage rec {
   meta = baseMeta // {
     description = "PostgreSQL database adapter for Python";
   };
-}
+})
