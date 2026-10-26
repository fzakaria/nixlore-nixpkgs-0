From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xss-lock: switch upstream, unstable-2018-05-31 -> 0.4.0
Date: Mon, 26 Oct 2026 13:55:09 +0000
Message-ID: <579226.patch.01ccf28b27b5@nixpkgs.nixlore.dev>
In-Reply-To: <579226@nixpkgs.nixlore.dev>
References: <579226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579226/commits/01ccf28b27b5d4ab3b15f44d4c032b58400f2867
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xss-lock/cmake-3.10.patch | 33 -----------------------
 pkgs/by-name/xs/xss-lock/package.nix      | 20 +++++---------
 2 files changed, 7 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/xs/xss-lock/cmake-3.10.patch

diff --git a/pkgs/by-name/xs/xss-lock/cmake-3.10.patch b/pkgs/by-name/xs/xss-lock/cmake-3.10.patch
deleted file mode 100644
index 6d75b8b70bd5..000000000000
--- a/pkgs/by-name/xs/xss-lock/cmake-3.10.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From be4ef8588a97235330b2b27f097e2c9f941f3c31 Mon Sep 17 00:00:00 2001
-From: Dave Walker <dave@daviey.com>
-Date: Thu, 9 Oct 2025 14:17:58 +0100
-Subject: [PATCH] Update CMake minimum required version to 3.10
-
-CMake 4 removed compatibility with CMake versions < 3.5, and versions
-between 3.5-3.10 are deprecated.
-
-This change updates the minimum required version to 3.10 to ensure
-compatibility with modern CMake versions including CMake 4.x.
-
-This issue is affecting NixOS users (see
-https://github.com/NixOS/nixpkgs/issues/450274) and will likely impact
-other distributions as they upgrade to CMake 4.x.
-
-Upstream PR: https://github.com/xdbob/xss-lock/pull/3
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index b1e96a4..9c6bcf0 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 2.8)
-+cmake_minimum_required(VERSION 3.10)
- project(xss-lock C)
- set(PROJECT_VERSION 0.3.0)
- 
--- 
-2.51.0
-
diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 0bd65d319027..c9d3ce727e54 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -13,26 +13,20 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xss-lock";
-  version = "0.3.0-unstable-2018-05-31";
+  version = "0.4.0";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "xdbob";
+    owner = "wavexx";
     repo = "xss-lock";
-    rev = "cd0b89df9bac1880ea6ea830251c6b4492d505a5";
-    hash = "sha256-B+aWFBBtp7bdlAHNP81vygM4+piqzjzxzo6YAt3DFhA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AtaNuEZhFpw9uimQkuMorBbTkE0J4h9fjV7ZEjz8mgg=";
   };
 
-  patches = [
-    # Update CMake minimum required version for CMake 4 compatibility
-    # https://github.com/xdbob/xss-lock/pull/3
-    ./cmake-3.10.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -50,7 +44,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Use external locker (such as i3lock) as X screen saver";
-    homepage = "https://github.com/xdbob/xss-lock";
+    homepage = "https://github.com/wavexx/xss-lock";
     license = lib.licenses.mit;
     mainProgram = "xss-lock";
     maintainers = with lib.maintainers; [
@@ -59,4 +53,4 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})
