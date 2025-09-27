From: "Luca Sartore" <lucasartore02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmysqlclient: move .so to /lib folder for compatibility with nix-ld
Date: Sat, 27 Sep 2025 09:57:27 +0000
Message-ID: <446597.patch.0fdb3302a764@nixpkgs.nixlore.dev>
In-Reply-To: <446597@nixpkgs.nixlore.dev>
References: <446597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446597/commits/0fdb3302a764facad7bb8c00337b27489ac013a8
X-GitHub-Login: lucaSartore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 4d4c9c214778..b42e083bc4ba 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -82,6 +82,12 @@ stdenv.mkDerivation {
     ln -sv mariadb_version.h $dev/include/mariadb/mysql_version.h
     ln -sv libmariadb.pc $dev/lib/pkgconfig/mysqlclient.pc
     install -Dm644 include/ma_config.h $dev/include/mariadb/my_config.h
+    # The dynamically loaded library must be found directly inside /lib
+    # This is necessary for nix-ld to work properly
+    # https://github.com/nix-community/nix-ld
+    ln -sv $out/lib/mysql/*.so $out/lib
+    ln -sv $out/lib/mysql/*.so.3 $out/lib
+    ln -sv $out/lib/mysql/*.a $out/lib
   '';
 
   meta = with lib; {
