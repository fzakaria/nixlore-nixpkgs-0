From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catimg: fix build with cmake 4
Date: Wed, 08 Oct 2025 12:41:39 +0000
Message-ID: <449906.patch.288698b6f30f@nixpkgs.nixlore.dev>
In-Reply-To: <449906@nixpkgs.nixlore.dev>
References: <449906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449906/commits/288698b6f30f18662fb110b0bbd525f7f91015c4
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake 4 removed compatibility with CMake versions < 3.5.
Set CMAKE_POLICY_VERSION_MINIMUM to 3.5 to fix the build failure.

Fixes: https://github.com/NixOS/nixpkgs/issues/449801
Signed-off-by: Dave Walker <dave@daviey.com>
---
 pkgs/by-name/ca/catimg/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ca/catimg/package.nix b/pkgs/by-name/ca/catimg/package.nix
index 9b2df1c394ec..64ede6e57525 100644
--- a/pkgs/by-name/ca/catimg/package.nix
+++ b/pkgs/by-name/ca/catimg/package.nix
@@ -17,6 +17,13 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
+
+  # Fix build with CMake 4: https://github.com/NixOS/nixpkgs/issues/449801
+  # CMake 4 removed support for CMake < 3.5, so we set the minimum policy version
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
   env = lib.optionalAttrs (stdenv.hostPlatform.libc == "glibc") {
     CFLAGS = "-D_DEFAULT_SOURCE";
   };
