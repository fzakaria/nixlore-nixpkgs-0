From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pktgen: remove gtk 2 support
Date: Thu, 23 Jul 2026 02:13:01 +0000
Message-ID: <544746.patch.42a7ebd15f19@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746/commits/42a7ebd15f19f4aa38abd752e52fa356addeca85
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is unmaintained upstream and is being removed from Nixpkgs where
possible. gtk 2 being disabled is already the default, so there's little
reason to keep the support around.
---
 pkgs/by-name/pk/pktgen/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
index 2084beea66c2..e4cb6944c325 100644
--- a/pkgs/by-name/pk/pktgen/package.nix
+++ b/pkgs/by-name/pk/pktgen/package.nix
@@ -11,9 +11,7 @@
   lua5_3,
   numactl,
   util-linux,
-  gtk2,
   which,
-  withGtk ? false,
   nix-update-script,
 }:
 
@@ -44,15 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     lua5_3
     numactl
     which
-  ]
-  ++ lib.optionals withGtk [
-    gtk2
   ];
 
   env = {
     RTE_SDK = dpdk;
-    GUI = lib.optionalString withGtk "true";
-
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=sign-compare"
     ];
