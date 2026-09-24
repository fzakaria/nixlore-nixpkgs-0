From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_hll: 2.18 -> 2.21
Date: Thu, 24 Sep 2026 08:03:28 +0000
Message-ID: <566414.patch.f2d8e4112032@nixpkgs.nixlore.dev>
In-Reply-To: <566414@nixpkgs.nixlore.dev>
References: <566414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566414/commits/f2d8e4112032b0af6c41bc11393b010b67fd95da
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/pg_hll.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
index 0354b6c337af..4e6f7ab7cd80 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hll.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   lib,
   postgresql,
   postgresqlBuildExtension,
@@ -8,23 +7,15 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_hll";
-  version = "2.18";
+  version = "2.21";
 
   src = fetchFromGitHub {
     owner = "citusdata";
     repo = "postgresql-hll";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Latdxph1Ura8yKEokEjalJ+/GY+pAKOT3GXjuLprj6c=";
+    hash = "sha256-+hMGs3jEKMUbPhR0DBGwwLczmiTriGyyvjEoReQYw/g=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-postgresql-18.patch";
-      url = "https://github.com/citusdata/postgresql-hll/commit/f998e234653ea397ddddc1278d1c02d8d011bd16.patch";
-      hash = "sha256-gF4f+B4Gu/QEyCGMfKLmRK6lNwgfd8lML55wMkhsSY4=";
-    })
-  ];
-
   meta = {
     description = "HyperLogLog for PostgreSQL";
     homepage = "https://github.com/citusdata/postgresql-hll";
