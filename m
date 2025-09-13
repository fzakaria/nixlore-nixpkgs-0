From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] tbb_2022: enable tests
Date: Sat, 13 Sep 2025 05:27:45 +0000
Message-ID: <442554.patch.c240345f2f6e@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554/commits/c240345f2f6e61de03e9bdad4997c367796486e4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbb_2022/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/tb/tbb_2022/package.nix b/pkgs/by-name/tb/tbb_2022/package.nix
index b4601f9154cc..31af81c371c8 100644
--- a/pkgs/by-name/tb/tbb_2022/package.nix
+++ b/pkgs/by-name/tb/tbb_2022/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   cmake,
   ninja,
+  ctestCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    ctestCheckHook
   ];
 
   patches = [
@@ -41,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  doCheck = true;
+
+  dontUseNinjaCheck = true;
+
   # Fix build with modern gcc
   # In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
   NIX_CFLAGS_COMPILE =
@@ -61,6 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
   ) "--undefined-version";
 
+  # The memory leak test fails on static Linux, despite passing on
+  # dynamic Musl.
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic) [
+    "test_arena_constraints"
+  ];
+
   # Disable failing test on musl
   # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
   postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
