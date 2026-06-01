From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jextract: fix build on Darwin
Date: Mon, 01 Jun 2026 02:30:06 +0000
Message-ID: <526579.patch.c1bbe8cbd957@nixpkgs.nixlore.dev>
In-Reply-To: <526579@nixpkgs.nixlore.dev>
References: <526579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526579/commits/c1bbe8cbd9577a1effc62f1894e3ec956d0a8952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the Linux patch to the initialization string for `clang_path_include`
instead of replacing `clang_path_include` with the patched string. This
allows the correct value for Darwin to be selected by the ternary expression.

(cherry picked from commit 6f2c0a34f359f019a961a8b63d92c70c4995ff5f)
---
 pkgs/by-name/je/jextract/copy_lib_clang.patch | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/je/jextract/copy_lib_clang.patch b/pkgs/by-name/je/jextract/copy_lib_clang.patch
index 4b910ae275bd..5c636b5ea21c 100644
--- a/pkgs/by-name/je/jextract/copy_lib_clang.patch
+++ b/pkgs/by-name/je/jextract/copy_lib_clang.patch
@@ -1,13 +1,13 @@
 diff --git a/build.gradle b/build.gradle
-index 9ce544a..0c77609 100644
+index 9ce544a..9445e97 100644
 --- a/build.gradle
 +++ b/build.gradle
-@@ -79,7 +79,7 @@ task copyLibClang(type: Sync) {
-             "libclang.so.${clang_version}" : "*clang*"
+@@ -76,7 +76,7 @@ task copyLibClang(type: Sync) {
+     // make sure we only pick up the "real" shared library file from LLVM installation
+     // (e.g. exclude symlinks on Linux)
+     def clang_path_include = (Os.isFamily(Os.FAMILY_UNIX) && !Os.isFamily(Os.FAMILY_MAC)) ?
+-            "libclang.so.${clang_version}" : "*clang*"
++            "libclang.so*" : "*clang*"
  
      from("${libclang_dir}") {
--        include(clang_path_include)
-+        include("libclang.so*")
-         include("libLLVM.*")
-         exclude("clang.exe")
-         into("libs")
+         include(clang_path_include)
