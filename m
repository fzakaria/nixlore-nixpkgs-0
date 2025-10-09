From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: fix CMake 4 compatibility with patch file
Date: Thu, 09 Oct 2025 14:21:30 +0000
Message-ID: <450313.patch.51640275eb64@nixpkgs.nixlore.dev>
In-Reply-To: <450313@nixpkgs.nixlore.dev>
References: <450313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450313/commits/51640275eb64be2906a40efd78fbbff0f4e0030a
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a patch file to update cmake_minimum_required from 3.7 to 3.10 in
the main CMakeLists.txt files. Keeps the existing postPatch for vendored
dependencies since those are git submodules that can't be easily patched
with patch files.

CMake 4 doesn't support versions older than 3.5, and versions between
3.5-3.10 are deprecated.

Upstream is working on a similar fix in https://github.com/OpenNMT/CTranslate2/pull/1907

Fixes: #450258
Signed-off-by: Dave Walker <dave@daviey.com>
---
 pkgs/by-name/ct/ctranslate2/cmake-3.10.patch | 44 ++++++++++++++++++++
 pkgs/by-name/ct/ctranslate2/package.nix      |  9 +++-
 2 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ct/ctranslate2/cmake-3.10.patch

diff --git a/pkgs/by-name/ct/ctranslate2/cmake-3.10.patch b/pkgs/by-name/ct/ctranslate2/cmake-3.10.patch
new file mode 100644
index 000000000000..de4ca879daf4
--- /dev/null
+++ b/pkgs/by-name/ct/ctranslate2/cmake-3.10.patch
@@ -0,0 +1,44 @@
+From 5aca1c2147825420dca2d69d0338a616755d38dc Mon Sep 17 00:00:00 2001
+From: Dave Walker <dave@daviey.com>
+Date: Thu, 9 Oct 2025 15:14:54 +0100
+Subject: [PATCH] Update CMake minimum required version to 3.10
+
+CMake 4 removed compatibility with CMake versions < 3.5, and versions
+between 3.5-3.10 are deprecated.
+
+This change updates the minimum required version to 3.10 to ensure
+compatibility with modern CMake versions including CMake 4.x.
+
+This issue is affecting NixOS users (see
+https://github.com/NixOS/nixpkgs/issues/450258) and will likely impact
+other distributions as they upgrade to CMake 4.x.
+
+Inspired by: https://github.com/OpenNMT/CTranslate2/pull/1907
+---
+ CMakeLists.txt                   | 2 +-
+ examples/wngt2020/CMakeLists.txt | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 62b99d1..ecc085c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.7)
++cmake_minimum_required(VERSION 3.10)
+ 
+ # Set policy for setting the MSVC runtime library for static MSVC builds
+ if(POLICY CMP0091)
+diff --git a/examples/wngt2020/CMakeLists.txt b/examples/wngt2020/CMakeLists.txt
+index d0a527d..da1e57d 100644
+--- a/examples/wngt2020/CMakeLists.txt
++++ b/examples/wngt2020/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.7)
++cmake_minimum_required(VERSION 3.10)
+ project(wngt2020)
+ set(CMAKE_CXX_STANDARD 11)
+ set(CMAKE_BUILD_TYPE Release)
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index aaa3cbb13e27..c0c3a00b3151 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -38,7 +38,14 @@ stdenv'.mkDerivation (finalAttrs: {
     hash = "sha256-EM2kunqtxo0BTIzrEomfaRsdav7sx6QEOhjDtjjSoYY=";
   };
 
-  # Fix CMake 4 compatibility
+  patches = [
+    # Update CMake minimum required version for CMake 4 compatibility
+    # https://github.com/NixOS/nixpkgs/issues/450258
+    # Inspired by: https://github.com/OpenNMT/CTranslate2/pull/1907
+    ./cmake-3.10.patch
+  ];
+
+  # Fix CMake 4 compatibility in vendored dependencies (submodules)
   postPatch = ''
     substituteInPlace third_party/cpu_features/CMakeLists.txt \
       --replace-fail \
