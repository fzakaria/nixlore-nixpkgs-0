From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river{,-classic}: fix build on aarch64
Date: Tue, 28 Jul 2026 01:39:17 +0000
Message-ID: <546515.patch.2b15e520fd4d@nixpkgs.nixlore.dev>
In-Reply-To: <546515@nixpkgs.nixlore.dev>
References: <546515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546515/commits/2b15e520fd4d7188740bc765be60eceb7b8d2160
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-classic/package.nix | 13 +++++++++----
 pkgs/by-name/ri/river/package.nix         | 13 +++++++++----
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index bd6bac085614..4af3f5d5012e 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -1,6 +1,7 @@
 {
   callPackage,
   fetchFromCodeberg,
+  fetchpatch,
   lib,
   libGL,
   libevdev,
@@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
   };
 
+  # this fixes aarch64 build, remove on next update
+  patches = [
+    (fetchpatch {
+      url = "https://codeberg.org/river/river-classic/commit/b1af960e1bea8506c25179775c18f902a5cb8c87.diff";
+      hash = "sha256-7X7/ZNLLGlkxr6y3bw/INIRSCXrn3ach7V319nHLIQ8=";
+    })
+  ];
+
   deps = callPackage ./build.zig.zon.nix { };
 
   nativeBuildInputs = [
@@ -104,9 +113,5 @@ stdenv.mkDerivation (finalAttrs: {
       rodrgz
     ];
     platforms = lib.platforms.linux;
-    badPlatforms = [
-      # Runs out of memory (using > 100GiB) while building
-      "aarch64-linux"
-    ];
   };
 })
diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index 0473c5d5d3a7..7e1f5da70e47 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchFromCodeberg,
+  fetchpatch,
   libGL,
   libx11,
   libevdev,
@@ -38,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-q4JAlr9/ex+BEgktBmFwOvZzQEAGvxXPD1QyKqyha4g=";
   };
 
+  # this fixes aarch64 build, remove on next update
+  patches = [
+    (fetchpatch {
+      url = "https://codeberg.org/river/river/commit/8a1afd94ca477045f39bf91ac9ec31da9e9f932a.diff";
+      hash = "sha256-oBbM1meVAFb6j+qIFeG8Ol+FVFllrvFSKtvcY2q3ESs=";
+    })
+  ];
+
   strictDeps = true;
 
   deps = callPackage ./build.zig.zon.nix { };
@@ -109,9 +118,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "river";
     platforms = lib.platforms.linux;
-    badPlatforms = [
-      # Runs out of memory (using > 100GiB) while building
-      "aarch64-linux"
-    ];
   };
 })
