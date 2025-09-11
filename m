From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libchdr: use cmakeEntries
Date: Thu, 11 Sep 2025 11:26:00 +0000
Message-ID: <442017.patch.98b355218f3e@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017/commits/98b355218f3ea1570e5d0730eb904fd635551bb1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchdr/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libchdr/package.nix b/pkgs/by-name/li/libchdr/package.nix
index f888b68d78dc..20fe7868bf12 100644
--- a/pkgs/by-name/li/libchdr/package.nix
+++ b/pkgs/by-name/li/libchdr/package.nix
@@ -31,14 +31,14 @@ stdenv.mkDerivation {
     zstd
   ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-    (lib.cmakeBool "INSTALL_STATIC_LIBS" stdenv.hostPlatform.isStatic)
-    (lib.cmakeBool "WITH_SYSTEM_ZLIB" true)
-    (lib.cmakeBool "WITH_SYSTEM_ZSTD" true)
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-  ];
+  cmakeEntries = {
+    BUILD_SHARED_LIBS = !stdenv.hostPlatform.isStatic;
+    INSTALL_STATIC_LIBS = stdenv.hostPlatform.isStatic;
+    WITH_SYSTEM_ZLIB = true;
+    WITH_SYSTEM_ZSTD = true;
+    CMAKE_INSTALL_LIBDIR = "lib";
+    CMAKE_INSTALL_INCLUDEDIR = "include";
+  };
 
   meta = {
     description = "Standalone library for reading MAME's CHDv1-v5 formats";
