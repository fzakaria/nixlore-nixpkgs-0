From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmysofa: enable tests
Date: Sat, 05 Sep 2026 15:42:56 +0000
Message-ID: <560238.patch.704f32146a3f@nixpkgs.nixlore.dev>
In-Reply-To: <560238@nixpkgs.nixlore.dev>
References: <560238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560238/commits/704f32146a3f80dfc255ca477f144bc74ca945ed
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmysofa/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmysofa/package.nix b/pkgs/by-name/li/libmysofa/package.nix
index 360cff5d871d..dc7c0e1f9efd 100644
--- a/pkgs/by-name/li/libmysofa/package.nix
+++ b/pkgs/by-name/li/libmysofa/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  cunit,
+  nodejs,
   zlib,
 }:
 
@@ -26,10 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ zlib ];
 
+  nativeCheckInputs = [ nodejs ];
+
+  checkInputs = [ cunit ];
+
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTS" false)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
+  doCheck = true;
+
   __structuredAttrs = true;
   strictDeps = true;
 
