From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pamix: 2.0 -> 2.1
Date: Sun, 08 Nov 2026 10:18:41 +0000
Message-ID: <584889.patch.4e9a2b7803ed@nixpkgs.nixlore.dev>
In-Reply-To: <584889@nixpkgs.nixlore.dev>
References: <584889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584889/commits/4e9a2b7803ed1ffa3083d266ed2ab9ae2f89fc38
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/pa/pamix/cmake-v4.patch | 19 -------------------
 pkgs/by-name/pa/pamix/package.nix    | 10 ++--------
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pamix/cmake-v4.patch

diff --git a/pkgs/by-name/pa/pamix/cmake-v4.patch b/pkgs/by-name/pa/pamix/cmake-v4.patch
deleted file mode 100644
index 60449298108d..000000000000
--- a/pkgs/by-name/pa/pamix/cmake-v4.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-From 00dc4f44c60e364ad898311677e4d1c8b026e1e0 Mon Sep 17 00:00:00 2001
-From: Skoh <101289702+SkohTV@users.noreply.github.com>
-Date: Thu, 9 Oct 2025 16:54:07 -0400
-Subject: [PATCH] Increase cmake_minimum_required: 2.8 -> 3.10
-
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ca6c3f8..edaf584 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 2.8)
-+cmake_minimum_required(VERSION 2.8...3.10)
- project(pamix C)
- 
- set(CMAKE_C_STANDARD 99)
diff --git a/pkgs/by-name/pa/pamix/package.nix b/pkgs/by-name/pa/pamix/package.nix
index b00acd585f27..c4fa50c8709a 100644
--- a/pkgs/by-name/pa/pamix/package.nix
+++ b/pkgs/by-name/pa/pamix/package.nix
@@ -11,25 +11,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pamix";
-  version = "2.0";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "patroclos";
     repo = "pamix";
     tag = finalAttrs.version;
-    hash = "sha256-7UPz6YpsnZHpW7sOJdJU2wQ5jyFPWTHxoknago0W+Ss=";
+    hash = "sha256-/57IFzfwmuGT9nBJVcYLk6sKG6Al6XKOlY42E3KdC6Q=";
   };
 
   preConfigure = ''
     substituteInPlace CMakeLists.txt --replace-fail "/etc" "$out/etc/xdg"
   '';
 
-  patches = [
-    # fix for CMake v4
-    # https://github.com/patroclos/PAmix/pull/83
-    ./cmake-v4.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
