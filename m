From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] justbuild: fix cross-compilation
Date: Mon, 07 Dec 2026 13:48:58 +0000
Message-ID: <598771.patch.81bbbe062dda@nixpkgs.nixlore.dev>
In-Reply-To: <598771@nixpkgs.nixlore.dev>
References: <598771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598771/commits/81bbbe062dda8d36e4744dc7c6587e839d49a49f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bin/bootstrap.py compiles just in stages and runs each stage's result to
build the next one. The build phase then runs the final just to build
just-mr. This fails when the build platform cannot run host binaries,
for example when cross-compiling from x86_64 to aarch64.

Since 1.6.7, bootstrap.py can use the just binary given in EXISTING_JUST
instead of bootstrapping one. When the build platform cannot run host
binaries, use the just from buildPackages.justbuild to build both just
and just-mr.

Cross-compiling also needs these changes:
- Set CC, CXX and AR in the build configuration. By default, justbuild
  runs cc, c++ and ar, but the cross toolchain only provides prefixed
  ones.
- Make the build rules call $PKG_CONFIG. They hardcode pkg-config, which
  is also prefixed when cross-compiling.
- Take protoc and grpc_cpp_plugin from buildPackages, because they run
  at build time.
---
 pkgs/by-name/ju/justbuild/package.nix | 28 +++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 4acdd53535b2..9d12596f4ea4 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -1,5 +1,6 @@
 {
   gccStdenv,
+  buildPackages,
   fetchFromGitHub,
   fetchurl,
   fetchpatch2,
@@ -28,6 +29,7 @@
   nix-update-script,
   testers,
   justbuild,
+  pkgsCross,
 }:
 let
   stdenv = gccStdenv;
@@ -84,11 +86,17 @@ stdenv.mkDerivation rec {
     python3
   ];
 
+  env = lib.optionalAttrs (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+    EXISTING_JUST = lib.getExe buildPackages.justbuild;
+  };
+
   postPatch = ''
     patchShebangs --build bin/just-mr.py bin/parallel-bootstrap-traverser.py
-    jq '.repositories.protobuf.pkg_bootstrap.local_path = "${protobuf}"' etc/repos.in.json > etc/repos.in.json.patched
+    substituteInPlace rules/CC/pkgconfig/EXPRESSIONS --replace-fail '"pkg-config"' "\"$PKG_CONFIG\""
+    # These paths only provide protoc, grpc_cpp_plugin and .proto files, not the libraries to link.
+    jq '.repositories.protobuf.pkg_bootstrap.local_path = "${buildPackages.protobuf}"' etc/repos.in.json > etc/repos.in.json.patched
     mv etc/repos.in.json.patched etc/repos.in.json
-    jq '.repositories.com_github_grpc_grpc.pkg_bootstrap.local_path = "${grpc}"' etc/repos.in.json > etc/repos.in.json.patched
+    jq '.repositories.com_github_grpc_grpc.pkg_bootstrap.local_path = "${buildPackages.grpc}"' etc/repos.in.json > etc/repos.in.json.patched
     mv etc/repos.in.json.patched etc/repos.in.json
     jq '.unknown.PATH = []' etc/toolchain/CC/TARGETS > etc/toolchain/CC/TARGETS.patched
     mv etc/toolchain/CC/TARGETS.patched etc/toolchain/CC/TARGETS
@@ -101,6 +109,10 @@ stdenv.mkDerivation rec {
     The build phase follows the bootstrap procedure that is explained in
     https://github.com/just-buildsystem/justbuild/blob/master/INSTALL.md
 
+    Bootstrapping runs the just binaries it builds. When the build platform
+    cannot run them, the just from buildPackages builds just and just-mr
+    instead.
+
     The bootstrap of the just binary depends on two proto libraries, which are
     supplied as external distfiles.
 
@@ -134,13 +146,20 @@ stdenv.mkDerivation rec {
     # Bootstrap just
     export PACKAGE=YES
     export NON_LOCAL_DEPS='[ "google_apis", "bazel_remote_apis" ]'
-    export JUST_BUILD_CONF=`echo $PATH | jq -R '{ ENV: { PATH: . }, "ADD_CXXFLAGS": ["-D__unix__", "-DFMT_HEADER_ONLY"], "ARCH": "'$(uname -m)'" }'`
+    export JUST_BUILD_CONF=$(jq -n --arg arch "$(uname -m)" '{
+      ENV: { PATH: env.PATH },
+      CC: env.CC,
+      CXX: env.CXX,
+      AR: env.AR,
+      ADD_CXXFLAGS: ["-D__unix__", "-DFMT_HEADER_ONLY"],
+      ARCH: $arch
+    }')
 
     mkdir ../build
     python3 ./bin/bootstrap.py `pwd` ../build "`pwd`/.distfiles"
 
     # Build compiled just-mr
-    ../build/out/bin/just install 'installed just-mr' -c ../build/build-conf.json -C ../build/repo-conf.json --output-dir ../build/out --local-build-root ../build/.just
+    ''${EXISTING_JUST:-../build/out/bin/just} install 'installed just-mr' -c ../build/build-conf.json -C ../build/repo-conf.json --output-dir ../build/out --local-build-root ../build/.just
 
     # convert man pages from Markdown to man
     find "./share/man" -name "*.md" -exec sh -c 'pandoc --standalone --to man -o "''${0%.md}" "''${0}"' {} \;
@@ -176,6 +195,7 @@ stdenv.mkDerivation rec {
       command = "just version";
       version = builtins.replaceStrings [ "." ] [ "," ] version;
     };
+    tests.cross = pkgsCross.aarch64-multiplatform.justbuild;
   };
 
   meta = {
