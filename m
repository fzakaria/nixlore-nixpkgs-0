From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperscan: add cmakeFlags for CMake >= 3.5
Date: Wed, 08 Oct 2025 18:49:35 +0000
Message-ID: <450025.patch.8fa90812c451@nixpkgs.nixlore.dev>
In-Reply-To: <450025@nixpkgs.nixlore.dev>
References: <450025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450025/commits/8fa90812c4512b3a7af663e1cd93a90c27c062a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bump_minimal_cmake_version.patch          | 21 +++++++++++++++++++
 pkgs/by-name/hy/hyperscan/package.nix         |  7 +++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyperscan/bump_minimal_cmake_version.patch

diff --git a/pkgs/by-name/hy/hyperscan/bump_minimal_cmake_version.patch b/pkgs/by-name/hy/hyperscan/bump_minimal_cmake_version.patch
new file mode 100644
index 000000000000..3be64f73d3f8
--- /dev/null
+++ b/pkgs/by-name/hy/hyperscan/bump_minimal_cmake_version.patch
@@ -0,0 +1,21 @@
+From 58fe9af10b20b4ca2d0a124b3b6c08cb06db5541 Mon Sep 17 00:00:00 2001
+From: Xeonacid <h.dwwwwww@gmail.com>
+Date: Tue, 14 Oct 2025 16:52:25 +0800
+Subject: [PATCH] Update minimal cmake version to 3.5
+
+Fix build error on cmake 4.0
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7757916d2..c0ea17ecd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required (VERSION 2.8.11)
++cmake_minimum_required (VERSION 3.5)
+ project (hyperscan C CXX)
+ 
+ set (HS_MAJOR_VERSION 5)
+
diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
index faf7de95740b..90c274d4aba7 100644
--- a/pkgs/by-name/hy/hyperscan/package.nix
+++ b/pkgs/by-name/hy/hyperscan/package.nix
@@ -23,6 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
   };
 
+  patches = [
+    # CMake 2.8 is deprecated and is no longer supported by CMake > 4
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    # upstream pr: https://github.com/intel/hyperscan/pull/452
+    ./bump_minimal_cmake_version.patch
+  ];
+
   outputs = [
     "out"
     "dev"
