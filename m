From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.psycopg.c: nuke libpq.dev refs in cython files
Date: Sat, 30 May 2026 15:38:08 +0000
Message-ID: <526000.patch.61e6dad91eda@nixpkgs.nixlore.dev>
In-Reply-To: <526000@nixpkgs.nixlore.dev>
References: <526000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526000/commits/61e6dad91eda3f6d1aba30a288792d6680ce7e7d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not want to rely on development headers at runtime if we do not need to.

Before: 243.72 MiB
After: 223.54 MiB
---
 pkgs/development/python-modules/psycopg/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 724a8287ea09..4e4200f9adba 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -4,6 +4,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
+  nukeReferences,
+  python,
   replaceVars,
 
   # build
@@ -78,12 +80,17 @@ let
 
     nativeBuildInputs = [
       libpq.pg_config
+      nukeReferences
     ];
 
     buildInputs = [
       libpq
     ];
 
+    postInstall = ''
+      nuke-refs $out/${python.sitePackages}/psycopg_c/{pq.c,_psycopg.c}
+    '';
+
     # tested in psycopg
     doCheck = false;
 
