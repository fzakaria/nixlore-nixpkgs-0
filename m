From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeglut: 3.6.0 -> 3.8.0
Date: Wed, 19 Nov 2025 22:07:57 +0000
Message-ID: <463305.patch.f1159132b8c4@nixpkgs.nixlore.dev>
In-Reply-To: <463305@nixpkgs.nixlore.dev>
References: <463305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463305/commits/f1159132b8c47272e3eaa29222eb46833f9bce29
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/freeglut/freeglut/releases/tag/v3.8.0
---
 pkgs/by-name/fr/freeglut/package.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 4397b47e08d5..9f5598e552b1 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   libICE,
   libXext,
   libXi,
@@ -16,29 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeglut";
-  version = "3.6.0";
+  version = "3.8.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/freeglut/freeglut-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-nD1NZRb7+gKA7ck8d2mPtzA+RDwaqvN9Jp4yiKbD6lI=";
+    hash = "sha256-Z03K/yUBDgnkUK7EWLiHDZ6YxG+ZU420V6tlmzIdmYk=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "freeglut-fix-cmake-4.patch";
-      url = "https://github.com/freeglut/freeglut/commit/2294389397912c9a6505a88221abb7dca0a4fb79.patch";
-      hash = "sha256-buNhlVUbDekklnar6KFWN/GUKE+jMEqTGrY3LY0LwVs=";
-    })
-
-    # Fix build with gcc15
-    # https://github.com/freeglut/freeglut/pull/187
-    (fetchpatch {
-      name = "freeglut-fix-fgPlatformDestroyContext-prototype-for-C23.patch";
-      url = "https://github.com/freeglut/freeglut/commit/800772e993a3ceffa01ccf3fca449d3279cde338.patch";
-      hash = "sha256-agXw3JHq81tx5514kkorvuU5mX4E3AV930hy1OJl4L0=";
-    })
-  ];
-
   outputs = [
     "out"
     "dev"
