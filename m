From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgroonga: 4.0.1 -> 4.0.2
Date: Sat, 13 Sep 2025 12:29:14 +0000
Message-ID: <442607.patch.a4e06d4a975f@nixpkgs.nixlore.dev>
In-Reply-To: <442607@nixpkgs.nixlore.dev>
References: <442607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442607/commits/a4e06d4a975f8f3da8ec5c55905714ef9615ecda
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/pgroonga/pgroonga/releases/tag/4.0.2

Fixes PostgreSQL 18 build.
---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 82611345c418..013c7d499088 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -11,13 +11,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgroonga";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "pgroonga";
     repo = "pgroonga";
     tag = "${finalAttrs.version}";
-    hash = "sha256-a5nNtlUiFBuuqWAjIN0gU/FaoV3VpJh+/fab8R/77dw=";
+    hash = "sha256-hZy2qDI9bNFvcm7SbCMZxixPEXgPmjmeEOM4VoXKttE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -34,11 +34,6 @@ postgresqlBuildExtension (finalAttrs: {
   ];
 
   meta = {
-    # PostgreSQL 18 support issue upstream: https://github.com/pgroonga/pgroonga/issues/708
-    # Check after next package update.
-    broken = lib.warnIf (
-      finalAttrs.version != "4.0.1"
-    ) "Is postgresql18Packages.pgroonga still broken?" (lib.versionAtLeast postgresql.version "18");
     description = "PostgreSQL extension to use Groonga as the index";
     longDescription = ''
       PGroonga is a PostgreSQL extension to use Groonga as the index.
