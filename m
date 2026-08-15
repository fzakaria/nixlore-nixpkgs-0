From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nunicode: 1.11.1 -> 1.12
Date: Sat, 15 Aug 2026 16:24:07 +0000
Message-ID: <553029.patch.fe6ce2a70b43@nixpkgs.nixlore.dev>
In-Reply-To: <553029@nixpkgs.nixlore.dev>
References: <553029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553029/commits/fe6ce2a70b436212a7e2b360367bbcdb4780214d
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bitbucket.org/alekseyt/nunicode/src/1.12/CHANGELOG
https://bitbucket.org/alekseyt/nunicode/branches/compare/refs/tags/1.12%0Drefs/tags/1.11.1
---
 pkgs/by-name/nu/nunicode/package.nix | 28 ++++------------------------
 1 file changed, 4 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/nu/nunicode/package.nix b/pkgs/by-name/nu/nunicode/package.nix
index 8849e7eb14d7..cce8f96b57be 100644
--- a/pkgs/by-name/nu/nunicode/package.nix
+++ b/pkgs/by-name/nu/nunicode/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nunicode";
-  version = "1.11.1";
+  version = "1.12";
 
   strictDeps = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "alekseyt";
     repo = "nunicode";
     tag = finalAttrs.version;
-    hash = "sha256-73jkbWbQGSya4hf+/5c2bpJsRmncgjA2m+6bud2UN0A=";
+    hash = "sha256-lYGO9WWywh3nJb7yryOnivw9MLYaldmPUr5/Pq5aie8=";
   };
 
   postPatch = ''
@@ -47,31 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ sqlite ];
 
-  # avoid name-clash on case-insensitive filesystems
-  cmakeBuildDir = "build-dir";
-
-  cmakeFlags = [
-    # fix compatibility with CMake (https://cmake.org/cmake/help/latest/command/cmake_minimum_required.html)
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
-  ];
+  cmakeFlags = [ (lib.cmakeBool "NU_BUILD_SQLITE3_EXT" true) ];
 
   doCheck = true;
 
-  checkPhase = ''
-    runHook preCheck
-
-    (
-    echo running SQLite testsuite
-
-    cd sqlite3
-    RESULT=$(../../sqlite3/testsuite < ../../sqlite3/tests.sql | sqlite3)
-    grep <<<$RESULT FAILED && echo SQLite testsuite failed && false
-
-    echo SQLite testsuite succeeded
-    )
-
-    runHook postCheck
-  '';
+  checkTarget = "nusqlite3_test";
 
   passthru.updateScript = nix-update-script { };
 
