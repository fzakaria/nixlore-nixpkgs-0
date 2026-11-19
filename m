From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_1011: 10.11.19 -> 10.11.20
Date: Thu, 19 Nov 2026 12:59:44 +0000
Message-ID: <590454.patch.a53a56d6ee29@nixpkgs.nixlore.dev>
In-Reply-To: <590454@nixpkgs.nixlore.dev>
References: <590454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590454/commits/a53a56d6ee2912001d123db112bc09108e8e0cc4
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 97f342a1b2e3..01c1d4cb6a7d 100644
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
@@ -410,8 +412,8 @@ self: {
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
