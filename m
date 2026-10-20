From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshadinglanguage: 1.15.6.0 -> 1.15.8.0
Date: Tue, 20 Oct 2026 03:47:02 +0000
Message-ID: <576221.patch.e8699b1d75ed@nixpkgs.nixlore.dev>
In-Reply-To: <576221@nixpkgs.nixlore.dev>
References: <576221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576221/commits/e8699b1d75eddf94b4305994bf0eea1086cff5fb
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openshadinglanguage/libclang-no-shared.patch      | 9 ++++-----
 pkgs/by-name/op/openshadinglanguage/package.nix          | 4 ++--
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch b/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch
index 25eb8619fb3b..dbe242c9a5ee 100644
--- a/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch
+++ b/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch
@@ -1,8 +1,7 @@
 diff --git a/src/cmake/modules/FindLLVM.cmake b/src/cmake/modules/FindLLVM.cmake
-index 56809dc3..b1a1ec1e 100644
 --- a/src/cmake/modules/FindLLVM.cmake
 +++ b/src/cmake/modules/FindLLVM.cmake
-@@ -103,19 +103,6 @@ if (NOT LLVM_LIBRARY)
+@@ -103,19 +103,6 @@
      set (LLVM_LIBRARY "${LLVM_LIBRARIES}")
  endif ()
  
@@ -19,6 +18,6 @@ index 56809dc3..b1a1ec1e 100644
 -    endif ()
 -endif ()
 -
- foreach (COMPONENT clangFrontend clangDriver clangSerialization
-                    clangParse clangSema clangAnalysis clangAST
-                    clangASTMatchers clangEdit clangLex
+ # libclang-cpp contains all the clang components we need, so the separate
+ # static archives are only a fallback for when it isn't present (such as an
+ # LLVM built with LLVM_LINK_LLVM_DYLIB=OFF). Linking both is redundant, and
diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index a6d762694ae7..713d05a6eccc 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openshadinglanguage";
-  version = "1.15.6.0";
+  version = "1.15.8.0";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenShadingLanguage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UOto23uF2WabTraR+pkLkg0zEPUUnDVmgnctZYzhqWk=";
+    hash = "sha256-+SJjrqcbtAlYbZQ4f0FnJ1rNlzRzmtWjJPzKxvx4g2c=";
   };
 
   patches = [ ./libclang-no-shared.patch ];
