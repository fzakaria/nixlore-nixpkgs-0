From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxc: use upstream patch for cmake compatibility
Date: Wed, 17 Dec 2025 09:02:36 +0000
Message-ID: <471599.patch.990a5022f739@nixpkgs.nixlore.dev>
In-Reply-To: <471599@nixpkgs.nixlore.dev>
References: <471599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471599/commits/990a5022f739d971fd8a5e02fbdadcd9170a1e85
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxc/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index cfbdd693d154..4a70bc0610c3 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   cmake,
   gfortran,
   perl,
@@ -26,6 +27,14 @@ stdenv.mkDerivation rec {
     hash = versionHashes."${version}";
   };
 
+  patches = [
+    # Fix build with newer CMake versions
+    (fetchpatch {
+      url = "https://gitlab.com/libxc/libxc/-/commit/450202adb8a3d698841dca853f2999b1befd932e.patch";
+      sha256 = "sha256-XDt7+TzszSu+X6/PS+T8Q9BP76+bAXC9FzkA6ueo/OA=";
+    })
+  ];
+
   # Timeout increase has already been included upstream in master.
   # Check upon updates if this can be removed.
   postPatch = ''
@@ -49,7 +58,6 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DENABLE_FORTRAN=ON"
     "-DBUILD_SHARED_LIBS=ON"
     "-DENABLE_XHOST=OFF"
