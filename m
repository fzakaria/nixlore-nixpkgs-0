From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.cc-wrapper: enable sanitizer checks on darwin
Date: Sat, 24 Oct 2026 13:28:38 +0000
Message-ID: <578326.patch.170f3c1b1c5a@nixpkgs.nixlore.dev>
In-Reply-To: <578326@nixpkgs.nixlore.dev>
References: <578326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578326/commits/170f3c1b1c5a0f822657597e9bdbec9d251ef7c8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runtimes were enabled in 654e19fb8311 ("llvmPackages.compiler-rt: always
build sanitizers on Darwin").

Skip static linking with Apple's system libc++, which has no static
archive.
---
 pkgs/test/cc-wrapper/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 9714b74d1550..61e9a9c3c0f1 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -3,14 +3,13 @@
   stdenv,
   glibc,
   buildPackages,
+  darwin,
 }:
 
 let
-  # Sanitizers are not supported on Darwin.
   # Sanitizer headers aren't available in older libc++ stdenvs due to a bug
   sanitizersWorking =
     (stdenv.buildPlatform == stdenv.hostPlatform)
-    && !stdenv.hostPlatform.isDarwin
     && !stdenv.hostPlatform.isMusl
     && (
       (stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion stdenv.cc.name) "5.0.0")
@@ -19,6 +18,7 @@ let
   staticLibc = lib.optionalString (stdenv.hostPlatform.libc == "glibc") "-L ${glibc.static}/lib";
   emulator = stdenv.hostPlatform.emulator buildPackages;
   isCxx = stdenv.cc.libcxx != null;
+  canLinkLibcxxStatically = !stdenv.hostPlatform.isDarwin || stdenv.cc.libcxx != darwin.libcxx;
   libcxxStdenvSuffix = lib.optionalString isCxx "-libcxx";
   CC = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}cc"}";
   CXX = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}c++"}";
@@ -61,15 +61,22 @@ stdenv.mkDerivation {
       ${READELF} -d ./atomics.so | grep libatomic.so && echo "ok" >&2 || echo "failed" >&2
     ''}
 
-    # Test that linking libc++ works, and statically.
+    # Test that linking libc++ works.
     ${lib.optionalString isCxx ''
       echo "checking whether can link with libc++... " >&2
       NIX_DEBUG=1 ${CXX} ${./cxx-main.cc} -c -o cxx-main.o
       NIX_DEBUG=1 ${CC} cxx-main.o -lc++ -o cxx-main
-      NIX_DEBUG=1 ${CC} cxx-main.o ${lib.getLib stdenv.cc.libcxx}/lib/libc++.a -o cxx-main-static
       ${emulator} ./cxx-main
-      ${emulator} ./cxx-main-static
-      rm cxx-main{,-static,.o}
+
+      # Apple's system libc++ only provides dynamic linker stubs in the SDK.
+      ${lib.optionalString canLinkLibcxxStatically ''
+        echo "checking whether can link with libc++ statically... " >&2
+        NIX_DEBUG=1 ${CC} cxx-main.o ${lib.getLib stdenv.cc.libcxx}/lib/libc++.a -o cxx-main-static
+        ${emulator} ./cxx-main-static
+        rm cxx-main-static
+      ''}
+
+      rm cxx-main{,.o}
     ''}
 
     ${lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.cc.isClang) ''
