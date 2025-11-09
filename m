From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swiftPackages.swift: ignore unguarded-availability error
Date: Sun, 09 Nov 2025 07:13:25 +0000
Message-ID: <459987.patch.89f7581b9e4c@nixpkgs.nixlore.dev>
In-Reply-To: <459987@nixpkgs.nixlore.dev>
References: <459987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459987/commits/89f7581b9e4c739a3d4a95559981112cd469ac11
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't figure out how to get CMake to set the correct target, as it
insisted on using OS X 10.9 no matter what I set.
---
 pkgs/development/compilers/swift/compiler/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index c71a22589d9f..5bb32d8496cd 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -523,8 +523,10 @@ stdenv.mkDerivation {
     # Add appleSwiftCore to the search paths. Adding the whole SDK results in build failures.
     OLD_NIX_SWIFTFLAGS_COMPILE="$NIX_SWIFTFLAGS_COMPILE"
     OLD_NIX_LDFLAGS="$NIX_LDFLAGS"
+    OLD_NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE"
     export NIX_SWIFTFLAGS_COMPILE=" -I ${appleSwiftCore}/lib/swift"
     export NIX_LDFLAGS+=" -L ${appleSwiftCore}/lib/swift"
+    export NIX_CFLAGS_COMPILE+=" -Wno-error=unguarded-availability"
   ''
   + ''
 
@@ -568,6 +570,7 @@ stdenv.mkDerivation {
     # Restore search paths to remove appleSwiftCore.
     export NIX_SWIFTFLAGS_COMPILE="$OLD_NIX_SWIFTFLAGS_COMPILE"
     export NIX_LDFLAGS="$OLD_NIX_LDFLAGS"
+    export NIX_CFLAGS_COMPILE="$OLD_NIX_CFLAGS_COMPILE"
   ''
   + ''
 
