From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] git-unroll: 0-unstable-2025-08-14 -> 0-unstable-2026-03-25
Date: Thu, 26 Mar 2026 03:02:36 +0000
Message-ID: <503577.patch.1221914398a6@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/1221914398a660b73f55a6ad564f38a346b09580
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-unroll/package.nix | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gi/git-unroll/package.nix b/pkgs/by-name/gi/git-unroll/package.nix
index 770fb128b206..41b90bd16917 100644
--- a/pkgs/by-name/gi/git-unroll/package.nix
+++ b/pkgs/by-name/gi/git-unroll/package.nix
@@ -2,11 +2,10 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  fetchpatch,
   makeWrapper,
   bash,
 
-  git,
+  gitMinimal,
   nix-prefetch-git,
   rWrapper,
   rPackages,
@@ -16,26 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-unroll";
-  version = "0-unstable-2025-08-14";
+  version = "0-unstable-2026-03-25";
 
   src = fetchFromCodeberg {
     owner = "gm6k";
     repo = "git-unroll";
-    rev = "a66aad56af0440e1d6e807518af298264861b2c7";
-    hash = "sha256-Mpc2p+W8PqQ6Os9AJJJwvL00a4cjFKBUTBG5bF+IzL4=";
+    rev = "62fc6ff3fcb62b6972182d64b4f3710c2188c082";
+    hash = "sha256-We3nbdZIxk27T2VXoKiwRTrBAZ2qoANpDpUXq+MgvbY=";
   };
 
-  patches = [
-    # Discovered when bumping pytorch to 2.10.0
-    # See https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-3814200207
-    # https://codeberg.org/gm6k/git-unroll/pulls/2
-    (fetchpatch {
-      name = "fix-name-decollision-for-multi-parent-submodules";
-      url = "https://codeberg.org/glepage/git-unroll/commit/3a16e138a6c4bc9d8226f025fb53e281c80fc1ef.patch";
-      hash = "sha256-mHDqpDh6aiQRDgfxeZs/ufa5Af0lDFDRGpSlmD1+kEo=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace unroll \
       --replace-fail "#! /usr/bin/env nix-shell" "#!/usr/bin/env bash" \
@@ -60,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/unroll \
       --prefix PATH : ${
         lib.makeBinPath [
-          git
+          gitMinimal
           nix-prefetch-git
           (rWrapper.override {
             packages = with rPackages; [
