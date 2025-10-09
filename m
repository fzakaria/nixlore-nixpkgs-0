From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catimg: fix build with cmake 4
Date: Thu, 09 Oct 2025 09:25:00 +0000
Message-ID: <450222.patch.993162a5f78d@nixpkgs.nixlore.dev>
In-Reply-To: <450222@nixpkgs.nixlore.dev>
References: <450222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450222/commits/993162a5f78d6ded701ab675703fe0a9169c0952
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches CMakeLists.txt to require CMake 3.10 instead of 2.8. CMake 4
doesn't support versions older than 3.5, and versions between 3.5-3.10
are deprecated.

Uses fetchpatch to pull the fix from the merged upstream PR.

Fixes: https://github.com/NixOS/nixpkgs/issues/449801
Signed-off-by: Dave Walker <dave@daviey.com>
---
 pkgs/by-name/ca/catimg/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/catimg/package.nix b/pkgs/by-name/ca/catimg/package.nix
index 64ede6e57525..7a0ee8b8d6cc 100644
--- a/pkgs/by-name/ca/catimg/package.nix
+++ b/pkgs/by-name/ca/catimg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 }:
 
@@ -16,14 +17,18 @@ stdenv.mkDerivation rec {
     sha256 = "0a2dswbv4xddb2l2d55hc43lzvjwrjs5z9am7v6i0p0mi2fmc89s";
   };
 
-  nativeBuildInputs = [ cmake ];
-
-  # Fix build with CMake 4: https://github.com/NixOS/nixpkgs/issues/449801
-  # CMake 4 removed support for CMake < 3.5, so we set the minimum policy version
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  patches = [
+    # Update CMake minimum required version for CMake 4 compatibility
+    # https://github.com/NixOS/nixpkgs/issues/449801
+    # https://github.com/posva/catimg/pull/73
+    (fetchpatch {
+      url = "https://github.com/posva/catimg/commit/155786229230e2ddc2dd97e4e0219d1e2aa66099.patch";
+      hash = "sha256-eDXYa8eGvhC7NGL6V+R3Ui5FBtx/APGUC6Sw9rv2ho4=";
+    })
   ];
 
+  nativeBuildInputs = [ cmake ];
+
   env = lib.optionalAttrs (stdenv.hostPlatform.libc == "glibc") {
     CFLAGS = "-D_DEFAULT_SOURCE";
   };
