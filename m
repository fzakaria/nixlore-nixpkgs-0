From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_118: 11.8.9 -> 11.8.10
Date: Thu, 19 Nov 2026 12:42:44 +0000
Message-ID: <590444.patch.e5ef6349ba8a@nixpkgs.nixlore.dev>
In-Reply-To: <590444@nixpkgs.nixlore.dev>
References: <590444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590444/commits/e5ef6349ba8aa3588e26909733518ed5cc3cc565
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 97f342a1b2e3..2c21ac3b9174 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -312,6 +312,8 @@ let
         postPatch = ''
           substituteInPlace scripts/galera_new_cluster.sh \
             --replace ":-mariadb" ":-mysql"
+          substituteInPlace plugin/auth_pam/testing/CMakeLists.txt \
+            --replace-fail "IF(INSTALL_MYSQLTESTDIR)" "IF(TRUE)"
         '';
 
         cmakeFlags =
@@ -420,7 +422,7 @@ self: {
   };
   mariadb_118 = self.callPackage generic {
     # Supported until 2028-06-04
-    version = "11.8.9";
-    hash = "sha256-LgFbfpEAQULtqLOiDTzrh1zyrlXnJgPnIizUl9Tlb8Y=";
+    version = "11.8.10";
+    hash = "sha256-d9Yqhkd9W4NtqWD1Io604TRYaSq3dfKtldVf1KTTsRc=";
   };
 }
