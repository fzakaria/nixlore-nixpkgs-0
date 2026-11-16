From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_bigm: fix build with PostgreSQL 19
Date: Mon, 16 Nov 2026 12:44:37 +0000
Message-ID: <588994.patch.3ad76d2b634d@nixpkgs.nixlore.dev>
In-Reply-To: <588994@nixpkgs.nixlore.dev>
References: <588994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588994/commits/3ad76d2b634d5434cdc2f4a6042a0922a6140d17
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index 2635113d73c2..d5210a0807c2 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   postgresql,
   postgresqlBuildExtension,
@@ -16,6 +17,14 @@ postgresqlBuildExtension (finalAttrs: {
     hash = "sha256-8V+sGebagYxXW1o2k2cNlGG4cFOObdRAvqCXKyR95hI=";
   };
 
+  patches = [
+    # Fix build with PostgreSQL 19, drop at the next release after v1.2-20250903
+    (fetchpatch2 {
+      url = "https://github.com/pgbigm/pg_bigm/commit/4f103a867ace5962a355f23eb156d92159442884.patch";
+      hash = "sha256-LVuV6Gq8jfokvZG16w5lvfLKbWqqWlAt9LkaqMlnoLA=";
+    })
+  ];
+
   makeFlags = [ "USE_PGXS=1" ];
 
   meta = {
