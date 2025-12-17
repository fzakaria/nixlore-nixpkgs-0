From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eiskaltdcpp: use lib.cmakeBool
Date: Wed, 17 Dec 2025 02:05:54 +0000
Message-ID: <471534.patch.63af1fa83cff@nixpkgs.nixlore.dev>
In-Reply-To: <471534@nixpkgs.nixlore.dev>
References: <471534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471534/commits/63af1fa83cff901f3eb4817452bfb9bd6226bcbe
X-GitHub-Login: miklosakos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/eiskaltdcpp/default.nix    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
index 60601ed56092..9e749cc96f0d 100644
--- a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
+++ b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
@@ -78,16 +78,16 @@ mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DDBUS_NOTIFY=ON"
-    "-DFREE_SPACE_BAR_C=ON"
-    "-DLUA_SCRIPT=ON"
-    "-DPERL_REGEX=ON"
-    "-DUSE_ASPELL=ON"
-    "-DUSE_CLI_JSONRPC=ON"
-    "-DUSE_MINIUPNP=ON"
-    "-DUSE_JS=ON"
-    "-DWITH_LUASCRIPTS=ON"
-    "-DWITH_SOUNDS=ON"
+    (lib.cmakeBool "DBUS_NOTIFY" true)
+    (lib.cmakeBool "FREE_SPACE_BAR_C" true)
+    (lib.cmakeBool "LUA_SCRIPT" true)
+    (lib.cmakeBool "PERL_REGEX" true)
+    (lib.cmakeBool "USE_ASPELL" true)
+    (lib.cmakeBool "USE_CLI_JSONRPC" true)
+    (lib.cmakeBool "USE_MINIUPNP" true)
+    (lib.cmakeBool "USE_JS" true)
+    (lib.cmakeBool "WITH_LUASCRIPTS" true)
+    (lib.cmakeBool "WITH_SOUNDS" true)
   ];
 
   postInstall = ''
