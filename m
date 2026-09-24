From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.cc-wrapper: check that rpath has -L symlinks into the store
Date: Thu, 24 Sep 2026 11:38:48 +0000
Message-ID: <566486.patch.c1634d3a2015@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486/commits/c1634d3a201554e594a74327330f309da05f21eb
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #472652, ld-wrapper dropped every -L directory outside the store
that is a symlink, and no test noticed.
The test fails on that code, and its relative-link case also fails with
only the dir="dir2" typo fixed.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/test/cc-wrapper/default.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 9dc3413f0e04..032ed7a64c31 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -23,6 +23,17 @@ let
   CC = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}cc"}";
   CXX = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}c++"}";
   READELF = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}readelf"}";
+  # ld-wrapper only computes an rpath for ELF shared libraries.
+  rpathWorking = stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic;
+  # A shared library in a store path of its own, so that only ld-wrapper's
+  # rpath logic can put its directory into the rpath.
+  fooLib = stdenv.mkDerivation {
+    name = "cc-wrapper-test-libfoo";
+    buildCommand = ''
+      mkdir -p $out/lib
+      $CC -shared -DVALUE=42 -o $out/lib/libfoo.so ${./foo.c}
+    '';
+  };
 in
 stdenv.mkDerivation {
   pname = "cc-wrapper-test-${stdenv.cc.cc.pname}${libcxxStdenvSuffix}";
@@ -143,6 +154,22 @@ stdenv.mkDerivation {
     NIX_LDFLAGS="-L$NIX_BUILD_TOP/foo/lib -rpath $NIX_BUILD_TOP/foo/lib" ${CC} -lfoo -o ldflags-check ${./ldflags-main.c}
     ${emulator} ./ldflags-check
 
+    ${lib.optionalString rpathWorking ''
+      # Regression test for https://github.com/NixOS/nixpkgs/pull/566486
+      echo "checking whether ld-wrapper follows -L symlinks into the store for the rpath... " >&2
+      mkdir links
+      ln -s ${fooLib}/lib links/foo-abs
+      # A relative target resolves against the link's directory, which is not
+      # the working directory.
+      mkdir links/sub
+      ln -s ../foo-abs links/sub/foo-rel
+      for link in links/foo-abs links/sub/foo-rel; do
+        ${CC} -L"$NIX_BUILD_TOP/$link" -lfoo -o symlink-rpath-check ${./ldflags-main.c}
+        ${READELF} -d symlink-rpath-check | grep -F "${fooLib}/lib"
+        ${emulator} ./symlink-rpath-check
+      done
+    ''}
+
     echo "Check whether -nostdinc and -nostdinc++ is handled correctly" >&2
     mkdir -p std-include
     cp ${./stdio.h} std-include/stdio.h
