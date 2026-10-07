From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osm2pgsql: use lua5_5
Date: Wed, 07 Oct 2026 18:18:21 +0000
Message-ID: <571454.patch.6edb510d396c@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454/commits/6edb510d396cb74491ccbc9fe4bd80e88fc2a20e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2pgsql/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
index dd679d231b4d..46e8d28be068 100644
--- a/pkgs/by-name/os/osm2pgsql/package.nix
+++ b/pkgs/by-name/os/osm2pgsql/package.nix
@@ -13,7 +13,7 @@
   libpq,
   python3,
   withLuaJIT ? false,
-  lua,
+  lua5_5,
   luajit,
   libosmium,
   nlohmann_json,
@@ -26,6 +26,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "osm2pgsql";
   version = "2.3.1";
+  # XXX: Check the Lua version on update
 
   src = fetchFromGitHub {
     owner = "osm2pgsql-dev";
@@ -63,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optional withLuaJIT luajit
-  ++ lib.optional (!withLuaJIT) lua;
+  ++ lib.optional (!withLuaJIT) lua5_5;
 
   cmakeFlags = [
     (lib.cmakeBool "EXTERNAL_LIBOSMIUM" true)
