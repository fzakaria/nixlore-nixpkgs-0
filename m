From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql19Packages.apache_datasketches: fix build
Date: Fri, 20 Nov 2026 11:34:01 +0000
Message-ID: <590824.patch.cba2da9cbb0d@nixpkgs.nixlore.dev>
In-Reply-To: <590824@nixpkgs.nixlore.dev>
References: <590824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590824/commits/cba2da9cbb0d62fdfc9e34e85bdbd149052898fa
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Postgres19 changes it's API in a fashion that our hardenings refuse to
accept.  This commit modifies apache_datasketches to allow for it.
---
 pkgs/servers/sql/postgresql/ext/apache_datasketches.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
index d215a5467bcf..5dd6f0d87667 100644
--- a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
+++ b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
@@ -42,6 +42,9 @@ postgresqlBuildExtension (finalAttrs: {
   # fails to build with boost 1.87
   buildInputs = [ boost186 ];
 
+  # https://github.com/apache/datasketches-postgresql/issues/82
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (lib.versionAtLeast postgresql.version "19") "-Wno-int-conversion";
+
   patches = [
     # https://github.com/apache/datasketches-cpp/pull/500
     (fetchpatch {
