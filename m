From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-migrate: fix startup panic, set version
Date: Sat, 07 Nov 2026 19:43:58 +0000
Message-ID: <584660.patch.ce8d05779f78@nixpkgs.nixlore.dev>
In-Reply-To: <584660@nixpkgs.nixlore.dev>
References: <584660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584660/commits/ce8d05779f7843823da13bf863b8f09e9ca2fbfe
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's release Makefile builds with a core database set that
excludes snowflake. gosnowflake 1.6.19 (added to tags in #300523)
parses bundled CA certificates in an init function; Go 1.23 started
rejecting one for its negative serial, causing every migrate invocation
to panic at startup.

Drop snowflake from tags to match upstream's release build and resolve
the panic without needing a godebug workaround.

Also stamp main.Version like upstream's Makefile does, so -version
prints 4.20.1 instead of "dev", and check it with versionCheckHook.

Assisted-by: Antigravity (gemini-3.8-flash)
---
 pkgs/by-name/go/go-migrate/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-migrate/package.nix b/pkgs/by-name/go/go-migrate/package.nix
index f4eb1bbcada2..8bd6d669f9e3 100644
--- a/pkgs/by-name/go/go-migrate/package.nix
+++ b/pkgs/by-name/go/go-migrate/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +21,11 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/migrate" ];
 
+  ldflags = [
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
   tags = [
     "cassandra"
     "clickhouse"
@@ -37,7 +43,6 @@ buildGoModule (finalAttrs: {
     "redshift"
     "rqlite"
     "shell"
-    "snowflake"
     "spanner"
     "sqlite3"
     "sqlserver"
@@ -46,6 +51,9 @@ buildGoModule (finalAttrs: {
     "yugabytedb"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "https://github.com/golang-migrate/migrate";
     description = "Database migrations. CLI and Golang library";
