From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] noctalia: drop released patch for tomlplusplus compat
Date: Wed, 09 Dec 2026 16:43:16 +0000
Message-ID: <599916.patch.d17d4d68d6be@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/d17d4d68d6be8fd27e6238db93c19eaf165d5d00
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0cb937470e9c8ac67ae58c38c26fb5ba5463f57a was merged just hours before
c65549689aa2d279a95e14fd4f94244bd3f7ca53 was made, so the latter didn't
have the patch in its parent and see it needed to be removed.
---
 pkgs/by-name/no/noctalia/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index ba6c2a29d632..6c0d1c953f57 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   nix-update-script,
 
   # build
@@ -68,15 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cYii5OGvs1KscSM72T1zr0BuTxSM6OyaRiGtIzCTwxs=";
   };
 
-  patches = [
-    # See https://github.com/noctalia-dev/noctalia/pull/5507
-    (fetchpatch2 {
-      name = "noctalia-tomlplusplus-3.5.0-compat.patch";
-      url = "https://github.com/noctalia-dev/noctalia/commit/3f790cf06ebc93284e571f43100e07cef3c8af0f.diff?full_index=1";
-      hash = "sha256-9kbqfImN5//uZGLCSQbyqxzBmUV2i1wKDdCl6EERFms=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
