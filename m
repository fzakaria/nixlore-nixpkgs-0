From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybugdb: fix build with GCC 16
Date: Fri, 23 Oct 2026 14:44:19 +0000
Message-ID: <577903.patch.4580cff590b2@nixpkgs.nixlore.dev>
In-Reply-To: <577903@nixpkgs.nixlore.dev>
References: <577903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577903/commits/4580cff590b275b1117eb79676e500def9c8859e
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybugdb/package.nix               |  4 ++++
 .../la/ladybugdb/thrift-include-cstdint.patch       | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/la/ladybugdb/thrift-include-cstdint.patch

diff --git a/pkgs/by-name/la/ladybugdb/package.nix b/pkgs/by-name/la/ladybugdb/package.nix
index 46aaf1b950dc..eab013d33630 100644
--- a/pkgs/by-name/la/ladybugdb/package.nix
+++ b/pkgs/by-name/la/ladybugdb/package.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3d0gsSLkO5Np6P4l8AEfEPvzMlkf2wYMCluAtDrwEDc=";
   };
 
+  patches = [
+    ./thrift-include-cstdint.patch
+  ];
+
   outputs = [
     "out"
     "lib"
diff --git a/pkgs/by-name/la/ladybugdb/thrift-include-cstdint.patch b/pkgs/by-name/la/ladybugdb/thrift-include-cstdint.patch
new file mode 100644
index 000000000000..227e1c4f661f
--- /dev/null
+++ b/pkgs/by-name/la/ladybugdb/thrift-include-cstdint.patch
@@ -0,0 +1,13 @@
+Thrift uses fixed-width integer types without including their defining header.
+Include <cstdint> explicitly for compatibility with newer GCC versions.
+
+--- a/third_party/thrift/Thrift.h
++++ b/third_party/thrift/Thrift.h
+@@ -42,6 +42,7 @@
+ #include <exception>
+ #include <typeinfo>
+ #include <cstddef>
++#include <cstdint>
+ 
+ #include "TLogging.h"
+ //#include <thrift/TOutput.h>
