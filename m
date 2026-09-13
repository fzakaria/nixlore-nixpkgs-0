From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-orc: fix build
Date: Sun, 13 Sep 2026 21:40:32 +0000
Message-ID: <563013.patch.e99a88325554@nixpkgs.nixlore.dev>
In-Reply-To: <563013@nixpkgs.nixlore.dev>
References: <563013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563013/commits/e99a8832555408778f7c175f18e29ad3c1d0fc5b
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-orc/package.nix          | 2 +-
 pkgs/development/libraries/protobuf/generic.nix | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 0034206b1d3d..417dbc034790 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     GTEST_HOME = gtest.dev;
     LZ4_HOME = lz4;
     ORC_FORMAT_URL = orc-format;
-    PROTOBUF_HOME = protobuf;
+    PROTOBUF_HOME = protobuf.full; # Configure script expects to find both executables and headers at this path.
     SNAPPY_HOME = snappy.dev;
     ZLIB_HOME = zlib.dev;
     ZSTD_HOME = zstd.dev;
diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 45db4049d10a..824156bcb44b 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -14,6 +14,7 @@
   version,
   hash,
   versionCheckHook,
+  symlinkJoin,
 
   # downstream dependencies
   python3,
@@ -183,6 +184,11 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     inherit abseil-cpp;
+
+    full = symlinkJoin {
+      inherit (finalAttrs.finalPackage) name;
+      paths = finalAttrs.finalPackage.all;
+    };
   };
 
   meta = {
