From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/61] python3Packages.materialx: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:26 +0000
Message-ID: <447364.patch.ccd7288e2604@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/ccd7288e2604d32f6c535405fe1f0f992aa2f7bb
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/materialx/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index 5d9a744079c3..96d3995259cd 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -11,7 +11,6 @@
   openimageio,
   imath,
   python,
-  apple-sdk_14,
 }:
 
 buildPythonPackage rec {
@@ -36,9 +35,6 @@ buildPythonPackage rec {
     openimageio
     imath
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_14
-  ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libX11
     libXt
@@ -46,6 +42,7 @@ buildPythonPackage rec {
   ];
 
   cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     (lib.cmakeBool "MATERIALX_BUILD_OIIO" true)
     (lib.cmakeBool "MATERIALX_BUILD_SHARED_LIBS" true)
     (lib.cmakeBool "MATERIALX_BUILD_PYTHON" true)
