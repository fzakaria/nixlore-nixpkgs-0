From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_1011: 10.11.19 -> 10.11.20, mariadb_114: 11.4.13 -> 11.4.14, mariadb_118: 11.8.9 -> 11.8.10
Date: Sun, 06 Dec 2026 16:46:36 +0000
Message-ID: <598367.patch.4f2a28736500@nixpkgs.nixlore.dev>
In-Reply-To: <598367@nixpkgs.nixlore.dev>
References: <598367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598367/commits/4f2a28736500cf5e725b893a30e71a895744dce4
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 126a521dee83..74bdb74b463a 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -319,6 +319,9 @@ let
           systemctl set-environment _WSREP_NEW_CLUSTER=--wsrep-new-cluster &&
               systemctl restart "''${1:-mysql.service}"
           EOF
+
+          substituteInPlace plugin/auth_pam/testing/CMakeLists.txt \
+            --replace-fail "IF(INSTALL_MYSQLTESTDIR)" "IF(TRUE)"
         '';
 
         cmakeFlags =
@@ -417,17 +420,17 @@ self: {
   # see https://mariadb.org/about/#maintenance-policy for EOLs
   mariadb_1011 = self.callPackage generic {
     # Supported until 2028-02-16
-    version = "10.11.19";
-    hash = "sha256-uOVD7mnTgPsc/VYyJvSeD+luTWfnt6kEXuUUoWjtIGY=";
+    version = "10.11.20";
+    hash = "sha256-rFwAP3JZUKTL+YKb2bGRtz+KsPJjDW28YpL8UkTTx8s=";
   };
   mariadb_114 = self.callPackage generic {
     # Supported until 2029-05-29
-    version = "11.4.13";
-    hash = "sha256-G7JUsQbQp8qHHPoY+m4Y1LgKdDD57J0VcexCcaE975Y=";
+    version = "11.4.14";
+    hash = "sha256-UpUCWDXaRJhxUYYG9QwRNAR9+XjkOTnkVTc33QeOEmE=";
   };
   mariadb_118 = self.callPackage generic {
     # Supported until 2028-06-04
-    version = "11.8.9";
-    hash = "sha256-LgFbfpEAQULtqLOiDTzrh1zyrlXnJgPnIizUl9Tlb8Y=";
+    version = "11.8.10";
+    hash = "sha256-d9Yqhkd9W4NtqWD1Io604TRYaSq3dfKtldVf1KTTsRc=";
   };
 }
