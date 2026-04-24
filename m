From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigen: 3.4.1 -> 5.0.1
Date: Fri, 24 Apr 2026 19:59:55 +0000
Message-ID: <513161.patch.5da3be438425@nixpkgs.nixlore.dev>
In-Reply-To: <513161@nixpkgs.nixlore.dev>
References: <513161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513161/commits/5da3be4384251b115e19ee30223ccbc9c6226c44
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ei/eigen/package.nix b/pkgs/by-name/ei/eigen/package.nix
index c127636f24c3..3d095a07ff7e 100644
--- a/pkgs/by-name/ei/eigen/package.nix
+++ b/pkgs/by-name/ei/eigen/package.nix
@@ -3,7 +3,6 @@
 
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
 
   # nativeBuildInputs
   cmake,
@@ -14,24 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eigen";
-  version = "3.4.1";
+  version = "5.0.1";
 
   src = fetchFromGitLab {
     owner = "libeigen";
     repo = "eigen";
     tag = finalAttrs.version;
-    hash = "sha256-NSq1tUfy2thz5gtsyASsKeYE4vMf71aSG4uXfrX86rk=";
+    hash = "sha256-8TW1MUXt2gWJmu5YbUWhdvzNBiJ/KIVwIRf2XuVZeqo=";
   };
 
-  patches = [
-    # fix bug1213 test
-    # ref https://gitlab.com/libeigen/eigen/-/merge_requests/2005 merged upstream
-    (fetchpatch {
-      url = "https://gitlab.com/libeigen/eigen/-/commit/3e1367a3b5efcdc8ce716db77a322cedeb5e01b4.patch";
-      hash = "sha256-oykUbzaZeVW1A8nBoiMtJvh68Zpu7PDFtAfAjtTQoC0=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
   ];
@@ -44,13 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "EIGEN_LEAVE_TEST_IN_ALL_TARGET" true) # Build tests in parallel
   ];
 
-  # too many flaky tests
-  doCheck = false;
+  doCheck = true;
 
   meta = {
     homepage = "https://eigen.tuxfamily.org";
     description = "C++ template library for linear algebra: vectors, matrices, and related algorithms";
-    license = lib.licenses.lgpl3Plus;
+    license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       raskin
     ];
