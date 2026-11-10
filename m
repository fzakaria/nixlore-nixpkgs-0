From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go-migrate: enable source drivers, drop unused tags
Date: Tue, 10 Nov 2026 02:55:45 +0000
Message-ID: <585881.patch.1cfbcb3852e1@nixpkgs.nixlore.dev>
In-Reply-To: <585881@nixpkgs.nixlore.dev>
References: <585881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585881/commits/1cfbcb3852e11f2949d03173bb6c3a60a0a6fe28
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable all upstream remote source drivers: aws_s3, bitbucket, github
  (which also builds github_ee), gitlab, go_bindata, godoc_vfs, and
  google_cloud_storage
- drop tags that do not gate any CLI drivers: crate (unimplemented
  upstream), multistmt (internal helper), shell, stub (built-in), and
  testing

Assisted-by: Antigravity (gemini-3.8-flash)
---
 pkgs/by-name/go/go-migrate/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-migrate/package.nix b/pkgs/by-name/go/go-migrate/package.nix
index dcda32ea49c0..521cb2a032f6 100644
--- a/pkgs/by-name/go/go-migrate/package.nix
+++ b/pkgs/by-name/go/go-migrate/package.nix
@@ -27,13 +27,20 @@ buildGoModule (finalAttrs: {
   ];
 
   tags = [
+    # Remote source drivers
+    "aws_s3"
+    "bitbucket"
+    "github" # Also builds github_ee
+    "gitlab"
+    "go_bindata"
+    "godoc_vfs"
+    "google_cloud_storage"
+    # Database drivers
     "cassandra"
     "clickhouse"
     "cockroachdb"
-    "crate"
     "firebird"
     "mongodb"
-    "multistmt"
     "mysql"
     "neo4j"
     "pgx"
@@ -42,12 +49,9 @@ buildGoModule (finalAttrs: {
     "ql"
     "redshift"
     "rqlite"
-    "shell"
     "spanner"
     "sqlite3"
     "sqlserver"
-    "stub"
-    "testing"
     "yugabytedb"
   ];
 
