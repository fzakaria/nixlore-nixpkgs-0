From: "netcrns" <crns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivan: cmake 4 patch
Date: Tue, 14 Oct 2025 00:47:45 +0000
Message-ID: <451827.patch.ec562ee7949b@nixpkgs.nixlore.dev>
In-Reply-To: <451827@nixpkgs.nixlore.dev>
References: <451827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451827/commits/ec562ee7949bb5b5b06ef34edd41ea8a20cc29c4
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vendoring the patch from a relevant pr
---
 pkgs/by-name/iv/ivan/cmake.patch | 19 +++++++++++++++++++
 pkgs/by-name/iv/ivan/package.nix |  4 ++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/iv/ivan/cmake.patch

diff --git a/pkgs/by-name/iv/ivan/cmake.patch b/pkgs/by-name/iv/ivan/cmake.patch
new file mode 100644
index 000000000000..4c02ce1c96aa
--- /dev/null
+++ b/pkgs/by-name/iv/ivan/cmake.patch
@@ -0,0 +1,19 @@
+From bbfcbd7c039ddcfc3f419a4a45eee0076696fd39 Mon Sep 17 00:00:00 2001
+From: ryfactor <6005108+ryfactor@users.noreply.github.com>
+Date: Fri, 13 Jun 2025 11:00:58 +1200
+Subject: [PATCH] Update CMake min version to 3.5
+
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e2358bad4..95db47bc7 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.8.12.2)
++cmake_minimum_required(VERSION 3.5)
+ project(ivan CXX C)
+ 
+ set(CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")
diff --git a/pkgs/by-name/iv/ivan/package.nix b/pkgs/by-name/iv/ivan/package.nix
index 46106beb314e..51c045bb67aa 100644
--- a/pkgs/by-name/iv/ivan/package.nix
+++ b/pkgs/by-name/iv/ivan/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-vqrQozsNrqW4oqoJ4V5E15AsMEuHq+pyZz7EtiA5euE=";
   };
 
+  patches = [
+    ./cmake.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
