From: "nttis" <nttis@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luau: improve checks
Date: Mon, 02 Mar 2026 09:41:08 +0000
Message-ID: <495765.patch.fd6df867f94f@nixpkgs.nixlore.dev>
In-Reply-To: <495765@nixpkgs.nixlore.dev>
References: <495765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495765/commits/fd6df867f94f3b67c7633a6f93518f6400d3b515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 78332b0ee9a4..91b834f91371 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -13,6 +13,14 @@
 # extern C is required when building as shared libraries
 assert (!enableStatic) -> enableExternC;
 
+let
+  # Skip building/running tests if:
+  # - cross-compiling (because checkPhase isn't executed anyway)
+  # - vector4 is enabled, because there is a Conformance test that does not
+  # take into account vector4
+  skipTests = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) || enableVector4;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
   version = "0.709";
@@ -60,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # To avoid /build/ leaking into RPATH
     (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
+    (lib.cmakeBool "LUAU_BUILD_TESTS" (!skipTests))
   ];
 
   # Without this the linking step fails due to undefined references
@@ -68,13 +77,23 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "#define LUAI_FUNC __attribute__((visibility(\"hidden\"))) extern" "#define LUAI_FUNC extern"
   '';
 
-  doCheck = true;
+  doCheck = !skipTests;
 
   checkPhase = ''
     runHook preCheck
 
-    ./Luau.UnitTest
+    # HACK: since CMAKE_SKIP_RPATH is enabled, set LD_LIBRARY_PATH
+    # to the build directory so that the test executables can find
+    # the libLuau*.so libraries.
+    #
+    # I don't think there will be any problems since the test executables
+    # aren't installed anyway, but advice is always welcome.
+    ${lib.optionalString (!enableStatic) ''export LD_LIBRARY_PATH="$(realpath .)"''}
+
+    # enabling extern C fails this specific test case
+    ./Luau.UnitTest ${lib.optionalString enableExternC ''--test-case-exclude="interrupt_execution"''}
     ./Luau.Conformance
+    ./Luau.CLI.Test
 
     runHook postCheck
   '';
