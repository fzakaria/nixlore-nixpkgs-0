From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pgadmin4: fix tests with postgresql 18.7
Date: Tue, 17 Nov 2026 14:06:53 +0000
Message-ID: <589528.patch.61a85404088d@nixpkgs.nixlore.dev>
In-Reply-To: <589528@nixpkgs.nixlore.dev>
References: <589528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589528/commits/61a85404088d48d6a5ae9e13325e0b40b3d5f589
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit d6d99fc498e755708ce912dcca25147021f2a4be)
---
 pkgs/by-name/pg/pgadmin4/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 5c15cf400ab3..751df1ae6606 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchpatch,
+  substitute,
   zlib,
   nixosTests,
   postgresqlTestHook,
@@ -66,7 +68,16 @@ pythonPackages.buildPythonApplication rec {
     ./expose-setup.py.patch
     # check for permission of /etc/pgadmin/config_system and don't fail
     ./check-system-config-dir.patch
-
+    # ignore internal column options such as PostgreSQL 18.7's pg_attver in generated SQL
+    # https://github.com/pgadmin-org/pgadmin4/pull/10780
+    (fetchpatch {
+      url = "https://github.com/pgadmin-org/pgadmin4/commit/88c3ac2db15ff8c53fa9b4f8b2d69c8f2b12e611.patch";
+      # 9.18 doesn't select attoptions for index columns
+      excludes = [
+        "web/pgadmin/browser/server_groups/servers/databases/schemas/tables/templates/indexes/sql/default/column_details.sql"
+      ];
+      hash = "sha256-if6GNnACJKiH9PTAPK6f+++96enXgcnujRb0ypH60Uw=";
+    })
   ];
 
   postPatch = ''
