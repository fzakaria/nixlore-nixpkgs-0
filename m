From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita-unwrapped: 6.0.4.1 -> 6.0.5.1
Date: Mon, 30 Nov 2026 00:32:25 +0000
Message-ID: <595316.patch.5664ffccf5a7@nixpkgs.nixlore.dev>
In-Reply-To: <595316@nixpkgs.nixlore.dev>
References: <595316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595316/commits/5664ffccf5a7bda058f9858cca37855227f059a1
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch to use fetchFromGitLab and git revision tag for source code,
because the KDE mirror removes old source code tarball when new patch
release come out.
---
 pkgs/by-name/kr/krita-unwrapped/package.nix | 28 ++++++---------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index 32aa6eb27b45..cc8b6123fa07 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -6,8 +6,7 @@
   curl,
   eigen_5,
   exiv2,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitLab,
   fftw,
   fribidi,
   giflib,
@@ -38,10 +37,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "krita-unwrapped";
 
-  version = "6.0.4.1";
-  src = fetchurl {
-    url = "mirror://kde/stable/krita/${finalAttrs.version}/krita-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6v8AUhlYUDqh0+8SBtdeALV+1lmT6VNonwoEhQQn4tg=";
+  version = "6.0.5.1";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "graphics";
+    repo = "krita";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lgKDGjFConUS0pHFPCHPVB2uJFHqkP6foebb+7GMcWg=";
   };
 
   nativeBuildInputs = [
@@ -126,20 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
         --replace '<openjpeg.h>' '<${openjpeg.incDir}/openjpeg.h>'
     '';
 
-  patches = [
-    (fetchpatch {
-      # Update SIP ABI to 13.8
-      url = "https://invent.kde.org/graphics/krita/-/commit/30182dbfe789c9b44e5762978bf9ebb22c4f72b6.patch";
-      hash = "sha256-IZNaRmDYnj7M+7gg3fqHrhI+t5fgE6/ecxWW6slvX4g=";
-    })
-    (fetchpatch {
-      # qt 6.12 support
-      # Fix invalid widget class name
-      url = "https://invent.kde.org/graphics/krita/-/commit/3f5b2882017f4e12c9b021de0ea24e6dd2eb26dd.patch";
-      hash = "sha256-Oq/ojwTYt2bmXQm0UuIVCIN+7PVgTO1WGbcFUnDDFIA=";
-    })
-  ];
-
   cmakeBuildType = "RelWithDebInfo";
 
   cmakeFlags = [
