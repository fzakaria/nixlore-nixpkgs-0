From: "QuincePie" <pie@quince.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracy: fix build with GCC 16
Date: Fri, 02 Oct 2026 20:09:44 +0000
Message-ID: <569565.patch.52fcfb362e50@nixpkgs.nixlore.dev>
In-Reply-To: <569565@nixpkgs.nixlore.dev>
References: <569565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569565/commits/52fcfb362e50835a35e445c3a1ebafa964c84526
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracy/package-versions.nix | 10 +++++++++-
 pkgs/by-name/tr/tracy/package.nix          |  2 ++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tracy/package-versions.nix b/pkgs/by-name/tr/tracy/package-versions.nix
index 908f5dbd7281..7209d58ecbaa 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchFromGitLab,
+  fetchpatch,
   fetchurl,
   callPackage,
 
@@ -49,7 +50,14 @@ let
       extraBuildInputs ? [ ],
     }:
     stdenv.mkDerivation {
-      inherit patches;
+      patches =
+        patches
+        # Fix build with GCC 16
+        ++ lib.optional (lib.versionOlder version "0.14.0") (fetchpatch {
+          name = "tracy-add-missing-cstdint-include.patch";
+          url = "https://github.com/wolfpld/tracy/commit/16af373a7ead507a6dfc541e784a8a8b57e5a6b8.patch";
+          hash = "sha256-hk+o1lqYudhEDgmrdqSZCLZXkoMi5RwDpRFs/DaaIZ0=";
+        });
 
       pname = "tracy";
       inherit version;
diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index f73ef36c7c82..bbf2cf6bf651 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchFromGitLab,
+  fetchpatch,
   fetchurl,
   callPackage,
 
@@ -43,6 +44,7 @@
     stdenv
     fetchFromGitHub
     fetchFromGitLab
+    fetchpatch
     fetchurl
     callPackage
 
