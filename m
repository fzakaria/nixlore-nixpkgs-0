From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] connectome-workbench: fix build with gcc15
Date: Mon, 30 Mar 2026 01:56:38 +0000
Message-ID: <504860.patch.345b9f650b63@nixpkgs.nixlore.dev>
In-Reply-To: <504860@nixpkgs.nixlore.dev>
References: <504860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504860/commits/345b9f650b633a05d04f1408572bdbdeb805a042
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/connectome-workbench/gcc15-cstdint.patch        | 10 ++++++++++
 pkgs/by-name/co/connectome-workbench/package.nix       |  5 +++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/co/connectome-workbench/gcc15-cstdint.patch

diff --git a/pkgs/by-name/co/connectome-workbench/gcc15-cstdint.patch b/pkgs/by-name/co/connectome-workbench/gcc15-cstdint.patch
new file mode 100644
index 000000000000..9b7e9fed0324
--- /dev/null
+++ b/pkgs/by-name/co/connectome-workbench/gcc15-cstdint.patch
@@ -0,0 +1,10 @@
+--- a/Common/CaretRgb.h
++++ b/Common/CaretRgb.h
+@@ -23,6 +23,7 @@
+ 
+ 
+ #include <array>
++#include <cstdint>
+ #include <memory>
+ 
+ namespace caret {
diff --git a/pkgs/by-name/co/connectome-workbench/package.nix b/pkgs/by-name/co/connectome-workbench/package.nix
index ecd7044c3d67..01e021edc0f7 100644
--- a/pkgs/by-name/co/connectome-workbench/package.nix
+++ b/pkgs/by-name/co/connectome-workbench/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
+  patches = [
+    # GCC 15 compatibility: add missing #include <cstdint>
+    ./gcc15-cstdint.patch
+  ];
+
   postPatch = ''
     substituteInPlace kloewe/{cpuinfo,dot}/CMakeLists.txt --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
   ''
