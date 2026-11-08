From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mariadb-connector-c*: enable strictDeps
Date: Sun, 08 Nov 2026 14:16:36 +0000
Message-ID: <584959.patch.e0a25f71f598@nixpkgs.nixlore.dev>
In-Reply-To: <584959@nixpkgs.nixlore.dev>
References: <584959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584959/commits/e0a25f71f5980c6788577f9fb8ea3589a172f0ff
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 7d7d2c7b3eaf..841bd356445b 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -78,7 +78,10 @@ stdenv.mkDerivation {
     cmakeFlagsArray+=("-DCMAKE_INSTALL_NAME_DIR=$out/lib/mariadb")
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    curl # for propagated krb5-config
+  ];
   propagatedBuildInputs = [
     curl
     openssl
@@ -87,6 +90,8 @@ stdenv.mkDerivation {
   ++ lib.optional isVer33 zstd;
   buildInputs = [ libiconv ];
 
+  strictDeps = true;
+
   postInstall = ''
     moveToOutput bin/mariadb_config "$dev"
   '';
