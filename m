From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgadmin4: fix tests with postgresql 18.7
Date: Mon, 16 Nov 2026 17:18:19 +0000
Message-ID: <589098.patch.d6d99fc498e7@nixpkgs.nixlore.dev>
In-Reply-To: <589098@nixpkgs.nixlore.dev>
References: <589098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589098/commits/d6d99fc498e755708ce912dcca25147021f2a4be
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pg/pgadmin4/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 06364810a948..6fb1a953fcd7 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchpatch,
   substitute,
   zlib,
   nixosTests,
@@ -62,7 +63,16 @@ pythonPackages.buildPythonApplication rec {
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
