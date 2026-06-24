From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_123: init at 12.3.4
Date: Wed, 24 Jun 2026 08:13:28 +0000
Message-ID: <534850.patch.8530adf7d1bc@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850/commits/8530adf7d1bcb9920a49cc187a4608b332d9f144
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes: https://mariadb.com/docs/release-notes/community-server/12.3/mariadb-12.3-changes-and-improvements
---
 pkgs/servers/sql/mariadb/default.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix      |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 5b410f5c56a9..6b61f7bdd946 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -85,6 +85,9 @@ let
           "man"
         ];
 
+        strictDeps = lib.versionAtLeast finalAttrs.version "12.3";
+        __structuredAttrs = lib.versionAtLeast finalAttrs.version "12.3";
+
         nativeBuildInputs = [
           cmake
           pkg-config
@@ -312,6 +315,12 @@ let
         postPatch = ''
           substituteInPlace scripts/galera_new_cluster.sh \
             --replace ":-mariadb" ":-mysql"
+        ''
+        # Since 12.3.4 the MTR PAM test files are only installed if INSTALL_MYSQLTESTDIR is set
+        # TODO: clear version gate with bumps to 10.11/11.4/11.8
+        + lib.optionalString (lib.versionAtLeast finalAttrs.version "12.3.4") ''
+          substituteInPlace plugin/auth_pam/testing/CMakeLists.txt \
+            --replace-fail "IF(INSTALL_MYSQLTESTDIR)" "IF(TRUE)"
         '';
 
         cmakeFlags =
@@ -428,4 +437,9 @@ self: {
     version = "11.8.9";
     hash = "sha256-LgFbfpEAQULtqLOiDTzrh1zyrlXnJgPnIizUl9Tlb8Y=";
   };
+  mariadb_123 = self.callPackage generic {
+    # Supported until June 2029
+    version = "12.3.4";
+    hash = "sha256-dark1I35BXNOJKhblVu83EP0sSK0ULxK0ryS9dGsV40=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f763fffbec..c6a6fd5ec30a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7065,6 +7065,7 @@ with pkgs;
     mariadb_1011
     mariadb_114
     mariadb_118
+    mariadb_123
     ;
   mariadb = mariadb_114;
   mariadb-embedded = mariadb.override { withEmbedded = true; };
