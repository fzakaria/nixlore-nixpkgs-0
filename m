From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solvespace: use system mimalloc
Date: Sat, 11 Oct 2025 00:57:06 +0000
Message-ID: <450858.patch.c99f33fb8931@nixpkgs.nixlore.dev>
In-Reply-To: <450858@nixpkgs.nixlore.dev>
References: <450858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450858/commits/c99f33fb8931b220a10ae643f2224cb7ed62c8bb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #450793
---
 pkgs/by-name/so/solvespace/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index 7db3f17c387f..a2ea0ca1a4f8 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   wrapGAppsHook3,
@@ -23,6 +24,7 @@
   libspnav,
   libthai,
   libxkbcommon,
+  mimalloc,
   pangomm,
   pcre,
   util-linuxMinimal, # provides libmount
@@ -42,6 +44,13 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/solvespace/files/solvespace-3.1-use-system-mimalloc.patch";
+      hash = "sha256-XEeh6vb4fYsTmAro1ZR/8NyFl+Y+S+m/Lx+tA7o2omM=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -67,6 +76,7 @@ stdenv.mkDerivation rec {
     libspnav
     libthai
     libxkbcommon
+    mimalloc
     pangomm
     pcre
     util-linuxMinimal
