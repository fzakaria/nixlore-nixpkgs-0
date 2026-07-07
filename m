From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lms: 3.74.0 -> 3.78.0; lms:Remove unused dependencies libICE and libSM
Date: Tue, 07 Jul 2026 20:16:48 +0000
Message-ID: <539369.patch.0ec6c7a7c2b9@nixpkgs.nixlore.dev>
In-Reply-To: <539369@nixpkgs.nixlore.dev>
References: <539369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539369/commits/0ec6c7a7c2b92d6b1bf982c2a34a75bb6a97fc33
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lms/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index bbd0c8e45af3..ba4165631e52 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -13,8 +13,6 @@
   graphicsmagick,
   ffmpeg,
   zlib,
-  libsm,
-  libice,
   stb,
   openssl,
   xxhash,
@@ -23,20 +21,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lms";
-  version = "3.74.0";
+  version = "3.78.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "lms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-D1Sg6XzZ8t/dFKrVh7k+KGLg2r6LeLGJk4FweVb4L1A=";
+    hash = "sha256-uOijIipay4ncE8hP6vJG9vOGiD/Ad6WJHEQ7P1HKi/Y=";
   };
 
   strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
+
   buildInputs = [
     gtest
     boost
@@ -44,11 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     taglib
     libconfig
     libarchive
-    graphicsmagick
     ffmpeg
     zlib
-    libsm
-    libice
     stb
     openssl
     xxhash
