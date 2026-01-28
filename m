From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] git-unroll: backport patch to fix edge case
Date: Wed, 28 Jan 2026 22:13:21 +0000
Message-ID: <484881.patch.a6fe0bf17148@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881/commits/a6fe0bf171484b6c5e7afb7c7b69363c3b740d67
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/gm6k/git-unroll/pulls/2
---
 pkgs/by-name/gi/git-unroll/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gi/git-unroll/package.nix b/pkgs/by-name/gi/git-unroll/package.nix
index 0a526fc5839a..770fb128b206 100644
--- a/pkgs/by-name/gi/git-unroll/package.nix
+++ b/pkgs/by-name/gi/git-unroll/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  fetchpatch,
   makeWrapper,
   bash,
 
@@ -24,6 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Mpc2p+W8PqQ6Os9AJJJwvL00a4cjFKBUTBG5bF+IzL4=";
   };
 
+  patches = [
+    # Discovered when bumping pytorch to 2.10.0
+    # See https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-3814200207
+    # https://codeberg.org/gm6k/git-unroll/pulls/2
+    (fetchpatch {
+      name = "fix-name-decollision-for-multi-parent-submodules";
+      url = "https://codeberg.org/glepage/git-unroll/commit/3a16e138a6c4bc9d8226f025fb53e281c80fc1ef.patch";
+      hash = "sha256-mHDqpDh6aiQRDgfxeZs/ufa5Af0lDFDRGpSlmD1+kEo=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace unroll \
       --replace-fail "#! /usr/bin/env nix-shell" "#!/usr/bin/env bash" \
