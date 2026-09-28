From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libphonenumber: only build static libraries on static platforms
Date: Mon, 28 Sep 2026 14:36:32 +0000
Message-ID: <567892.patch.0b2cf06740ad@nixpkgs.nixlore.dev>
In-Reply-To: <567892@nixpkgs.nixlore.dev>
References: <567892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567892/commits/0b2cf06740ad469e9b456612dd31e7d440963ed1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphonenumber/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 92bbaf2dabd0..dfe310bc752a 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -38,6 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-include-dir.patch
   ];
 
+  # Upstream compiles a test program which is hardcoded to link against the static versions of the compiled libraries.
+  # Without this change, we can't disable building static libraries on non-static platforms.
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+    substituteInPlace cpp/CMakeLists.txt \
+      --replace-fail 'target_link_libraries (geocoding_test_program geocoding phonenumber)' 'target_link_libraries (geocoding_test_program geocoding-shared phonenumber-shared)'
+  '';
+
   outputs = [
     "out"
     "dev"
@@ -87,8 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
       USE_STDMUTEX = true;
       USE_STD_MAP = true;
 
-      BUILD_SHARED_LIBS = true;
-      BUILD_STATIC_LIB = true;
+      BUILD_SHARED_LIBS = !stdenv.hostPlatform.isStatic;
+      BUILD_STATIC_LIB = stdenv.hostPlatform.isStatic;
     }
     ++ [
       (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
