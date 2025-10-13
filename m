From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-file-browser: fix cmake 4 compatiblity
Date: Mon, 13 Oct 2025 17:12:40 +0000
Message-ID: <451728.patch.dfe1b10b1d62@nixpkgs.nixlore.dev>
In-Reply-To: <451728@nixpkgs.nixlore.dev>
References: <451728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451728/commits/dfe1b10b1d621a888c53c3e47acde7b74f060160
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix_cmake_min_version.patch               | 21 +++++++++++++++++++
 pkgs/by-name/ro/rofi-file-browser/package.nix |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ro/rofi-file-browser/fix_cmake_min_version.patch

diff --git a/pkgs/by-name/ro/rofi-file-browser/fix_cmake_min_version.patch b/pkgs/by-name/ro/rofi-file-browser/fix_cmake_min_version.patch
new file mode 100644
index 000000000000..aa50495a86ef
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-file-browser/fix_cmake_min_version.patch
@@ -0,0 +1,21 @@
+From 4b5e65169f2cc5654685841fa7e7553d3aacce3f Mon Sep 17 00:00:00 2001
+From: Bob van der Linden <bobvanderlinden@gmail.com>
+Date: Mon, 13 Oct 2025 17:19:52 +0200
+Subject: [PATCH] cmake: minimum version 2.8 -> 3.10
+
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6d8b58f..6dff2c0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ include(CheckSymbolExists)
+ 
+-cmake_minimum_required(VERSION 2.8)
++cmake_minimum_required(VERSION 3.10)
+ project(rofi-file-browser-extended)
+ 
+ 
diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
index 87a0c68619b9..280af2b819d5 100644
--- a/pkgs/by-name/ro/rofi-file-browser/package.nix
+++ b/pkgs/by-name/ro/rofi-file-browser/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     ./fix_incompatible_pointer_type.patch
     ./fix_build_on_i686.patch
     ./fix_recent_glib_deprecation_warning.patch
+    ./fix_cmake_min_version.patch
   ];
 
   prePatch = ''
