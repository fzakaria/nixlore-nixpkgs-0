From: "Luca Sartore" <lucasartore02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmysqlclient: make copy command indipendent from .so version
Date: Sat, 27 Sep 2025 09:57:28 +0000
Message-ID: <446597.patch.ff0cfc55c4ac@nixpkgs.nixlore.dev>
In-Reply-To: <446597@nixpkgs.nixlore.dev>
References: <446597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446597/commits/ff0cfc55c4ac8651a8a253276e035e960da0b239
X-GitHub-Login: lucaSartore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index b42e083bc4ba..299a0adbe16d 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -85,8 +85,7 @@ stdenv.mkDerivation {
     # The dynamically loaded library must be found directly inside /lib
     # This is necessary for nix-ld to work properly
     # https://github.com/nix-community/nix-ld
-    ln -sv $out/lib/mysql/*.so $out/lib
-    ln -sv $out/lib/mysql/*.so.3 $out/lib
+    ln -sv $out/lib/mysql/*.so* $out/lib
     ln -sv $out/lib/mysql/*.a $out/lib
   '';
 
