From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunwind: remove obsolete aarch64 musl CFLAGS
Date: Thu, 28 Aug 2025 15:26:32 +0000
Message-ID: <437947.patch.1d1439fc12ef@nixpkgs.nixlore.dev>
In-Reply-To: <437947@nixpkgs.nixlore.dev>
References: <437947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437947/commits/1d1439fc12efbd5ca178f0e85aa778fcfb1cd018
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to have been necessary since
8a82e6fade76 ("libunwind: 1.7.2 -> 1.8.0").
---
 pkgs/development/libraries/libunwind/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index 6e04c94e78d7..fdd972ef46d7 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -45,10 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Without latex2man, no man pages are installed despite being
     # prebuilt in the source tarball.
     "LATEX2MAN=${buildPackages.coreutils}/bin/true"
-  ]
-  # See https://github.com/libunwind/libunwind/issues/693
-  ++ lib.optionals (with stdenv.hostPlatform; isAarch64 && isMusl && !isStatic) [
-    "CFLAGS=-mno-outline-atomics"
   ];
 
   propagatedBuildInputs = [ xz ];
