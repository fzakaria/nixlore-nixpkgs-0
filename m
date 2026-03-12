From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghostty: always build tests in debug mode
Date: Thu, 12 Mar 2026 00:56:48 +0000
Message-ID: <499099.patch.0909454c8451@nixpkgs.nixlore.dev>
In-Reply-To: <499099@nixpkgs.nixlore.dev>
References: <499099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499099/commits/0909454c8451c50bf19f4b1086512c4a62473008
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See attached comment in diff.

(cherry picked from commit 313696000a9166b53a81b936449a1136969be6a6)
---
 pkgs/by-name/gh/ghostty/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 8b0b369c35de..a9ae7e24777c 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -34,7 +34,7 @@ let
   zig = zig_0_15;
 
   zig_hook = zig.hook.overrideAttrs {
-    zig_default_flags = "-Dcpu=baseline -Doptimize=${optimizeLevel} --color off";
+    zig_default_flags = "-Dcpu=baseline --color off";
   };
 in
 
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
   ];
 
-  zigBuildFlags = [
+  zigCheckFlags = [
     "--system"
     "${finalAttrs.deps}"
     "-Dversion-string=${finalAttrs.version}"
@@ -104,7 +104,12 @@ stdenv.mkDerivation (finalAttrs: {
     inherit glslang;
   };
 
-  zigCheckFlags = finalAttrs.zigBuildFlags;
+  # Only specify the optimization level for the actual build.
+  # Tests do not work on ReleaseFast as they rely on triggering
+  # specific integrity violations within the internal data structures.
+  zigBuildFlags = finalAttrs.zigCheckFlags ++ [
+    "-Doptimize=${optimizeLevel}"
+  ];
 
   doCheck = true;
 
