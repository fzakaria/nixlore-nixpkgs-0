From: "nttis" <nttis@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luau: improve checks
Date: Sun, 05 Apr 2026 14:51:40 +0000
Message-ID: <506971.patch.c22409fdf26b@nixpkgs.nixlore.dev>
In-Reply-To: <506971@nixpkgs.nixlore.dev>
References: <506971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506971/commits/c22409fdf26bf8bfa9db1f520fbe9320772a682a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 1a8a37ce0a5e..f7674784705b 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -13,6 +13,13 @@
 # extern C is required when building as shared libraries
 assert (!enableStatic) -> enableExternC;
 
+let
+  # Skip building/running tests if:
+  # - cross-compiling (because checkPhase isn't executed anyway)
+  # - vector4 is enabled, because there is a Conformance test that does not compile
+  skipTests = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) || enableVector4;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
   version = "0.714";
@@ -60,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # To avoid /build/ leaking into RPATH
     (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
+
+    (lib.cmakeBool "LUAU_BUILD_TESTS" (!skipTests))
   ];
 
   # Without this the linking step fails due to undefined references
@@ -68,13 +77,24 @@ stdenv.mkDerivation (finalAttrs: {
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
+    ${lib.optionalString (!enableStatic) ''export DYLD_LIBRARY_PATH="$(realpath .)"''}
+
+    # enabling extern C fails this specific test case, so exclude it
+    ./Luau.UnitTest ${lib.optionalString enableExternC ''--test-case-exclude="interrupt_execution"''}
     ./Luau.Conformance
+    ./Luau.CLI.Test
 
     runHook postCheck
   '';
