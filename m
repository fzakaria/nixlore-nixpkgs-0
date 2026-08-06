From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] pkgsStatic.lua.pkgs.libluv: fix build
Date: Thu, 06 Aug 2026 12:54:24 +0000
Message-ID: <549867.patch.d328bfb521b5@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/d328bfb521b56b8fa7fe8d2cd3a0f11ba9114909
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/luv/lib.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/luv/lib.nix b/pkgs/development/lua-modules/luv/lib.nix
index d13961b8259e..7ff3f705ec70 100644
--- a/pkgs/development/lua-modules/luv/lib.nix
+++ b/pkgs/development/lua-modules/luv/lib.nix
@@ -13,7 +13,8 @@ stdenv.mkDerivation {
   inherit (lua.pkgs.luv) version src meta;
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
     "-DBUILD_MODULE=OFF"
     "-DWITH_SHARED_LIBUV=ON"
     "-DLUA_BUILD_TYPE=System"
