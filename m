From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: fix tests on musl
Date: Tue, 06 Oct 2026 14:30:37 +0000
Message-ID: <570907.patch.a66e91bfe80c@nixpkgs.nixlore.dev>
In-Reply-To: <570907@nixpkgs.nixlore.dev>
References: <570907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570907/commits/a66e91bfe80ca283699cc40cffb9943395cdeb81
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since test failures now fail the build, pkgsMusl.sqlite fails in
checkPhase for two reasons:

- testrunner builds fuzzcheck-asan and fuzzcheck-ubsan, which cannot be
  linked because neither GCC's libsanitizer nor compiler-rt's sanitizers
  are built for musl. Exclude them with a testrunner pattern.

- capi3c.test, a copy of capi3.test, still runs the intentional
  use-after-free cases that upstream disabled in capi3.test because they
  occasionally segfault. musl's allocator makes them segfault reliably.
  Disable them the same way upstream did.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/libraries/sqlite/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 7f4becd3b158..65ab0edbc58b 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -105,6 +105,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./separate-build-and-host-tcl.patch
   ];
 
+  # capi3c.test is a copy of capi3.test, but upstream only disabled the
+  # intentional use-after-free cases in the original. They segfault with
+  # allocators that return freed memory to the OS eagerly, such as musl's.
+  postPatch = ''
+    substituteInPlace test/capi3c.test \
+      --replace-fail \
+        'if {[clang_sanitize_address]==0} {' \
+        'if {0 && [clang_sanitize_address]==0} {'
+  '';
+
   buildInputs = [
     zlib
   ]
@@ -194,6 +204,9 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = stdenv.hostPlatform.isLinux;
   # When tcl is not available, only run test targets that don't need it.
   checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
+  # Neither GCC's libsanitizer nor compiler-rt's sanitizers are built for
+  # musl, so the fuzzcheck-asan and fuzzcheck-ubsan programs cannot be linked.
+  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [ "TSTRNNR_OPTS=~fuzzcheck-%san" ];
 
   passthru = {
     tests = {
