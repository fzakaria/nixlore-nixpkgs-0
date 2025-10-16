From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastpass-cli: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 01:35:02 +0000
Message-ID: <452443.patch.02f2321446ce@nixpkgs.nixlore.dev>
In-Reply-To: <452443@nixpkgs.nixlore.dev>
References: <452443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452443/commits/02f2321446ce9b527387a1c202d007f4cb5761a3
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CMake 4 is no longer retro compatible with versions < 3.5
---
 .../716-bump-cmake-minimum-version.patch      | 27 +++++++++++++++++++
 pkgs/by-name/la/lastpass-cli/package.nix      |  9 +++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/la/lastpass-cli/716-bump-cmake-minimum-version.patch

diff --git a/pkgs/by-name/la/lastpass-cli/716-bump-cmake-minimum-version.patch b/pkgs/by-name/la/lastpass-cli/716-bump-cmake-minimum-version.patch
new file mode 100644
index 000000000000..0b29209cc63d
--- /dev/null
+++ b/pkgs/by-name/la/lastpass-cli/716-bump-cmake-minimum-version.patch
@@ -0,0 +1,27 @@
+From 31a4ad5f735933ff8e96403103d5b4f61faee945 Mon Sep 17 00:00:00 2001
+From: Yaksh Bariya <yakshbari4@gmail.com>
+Date: Wed, 11 Jun 2025 06:37:27 +0530
+Subject: [PATCH] fix builds with cmake 4.x
+
+---
+ CMakeLists.txt | 8 +++++---
+ 1 file changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index efc6ba0..cd693f4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,8 +1,10 @@
+-if(${CMAKE_MAJOR_VERSION}.${CMAKE_MINOR_VERSION} VERSION_LESS 3.1)
++if(${CMAKE_MAJOR_VERSION}.${CMAKE_MINOR_VERSION} VERSION_GREATER_EQUAL 4.0)
++  cmake_minimum_required(VERSION 4.0)
++elseif(${CMAKE_MAJOR_VERSION}.${CMAKE_MINOR_VERSION} VERSION_GREATER_EQUAL 3.1)
++  cmake_minimum_required(VERSION 3.1)
++else()
+   set(CMAKE_LEGACY_CYGWIN_WIN32 0) # Remove when CMake > 2.8.4 is required
+   cmake_minimum_required(VERSION 2.8)
+-else()
+-  cmake_minimum_required(VERSION 3.1)
+ endif()
+ 
+ project(lpass)
diff --git a/pkgs/by-name/la/lastpass-cli/package.nix b/pkgs/by-name/la/lastpass-cli/package.nix
index 6fb4c732c92a..5aff38e0831f 100644
--- a/pkgs/by-name/la/lastpass-cli/package.nix
+++ b/pkgs/by-name/la/lastpass-cli/package.nix
@@ -11,6 +11,7 @@
   curl,
   libxml2,
   libxslt,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,6 +45,14 @@ stdenv.mkDerivation rec {
     "install-doc"
   ];
 
+  patches = [
+    # CMake 3.1 is deprecated and no longer supported by CMake > 4
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    # The patch comes from https://github.com/lastpass/lastpass-cli/pull/716 while
+    # it is not merged and integrated in a new release.
+    ./716-bump-cmake-minimum-version.patch
+  ];
+
   postInstall = ''
     install -Dm644 -T ../contrib/lpass_zsh_completion $out/share/zsh/site-functions/_lpass
     install -Dm644 -T ../contrib/completions-lpass.fish $out/share/fish/vendor_completions.d/lpass.fish
