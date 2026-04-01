From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgvector: use lib.meta.availableOn to only run tests when supported
Date: Wed, 01 Apr 2026 12:41:41 +0000
Message-ID: <505685.patch.3d88fa9ca887@nixpkgs.nixlore.dev>
In-Reply-To: <505685@nixpkgs.nixlore.dev>
References: <505685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505685/commits/3d88fa9ca887536d274bb26d23aa250a32908d58
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgvector/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index 66351f445a6e..ea10cac552ce 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -60,6 +61,8 @@ buildPythonPackage rec {
     sqlmodel
   ];
 
+  doCheck = lib.meta.availableOn stdenv.buildPlatform postgresqlTestHook;
+
   env = {
     PGDATABASE = "pgvector_python_test";
     postgresqlEnableTCP = 1;
