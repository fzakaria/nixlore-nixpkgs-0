From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/82] picolibc: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:50 +0000
Message-ID: <557451.patch.ada787547fcc@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/ada787547fccec71df54d565ddb901c1a10b219d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344179652
---
 pkgs/by-name/pi/picolibc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index 0bffb8ddd2e9..d9bf1a174531 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -1,5 +1,6 @@
 {
   stdenvNoLibc,
+  fetchpatch,
   buildPackages,
   fetchFromGitHub,
   lib,
@@ -34,6 +35,14 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     hash = "sha256-FhTNgffsnHbzIXOOwCMe6O1FGkEtqWfw+e30RW+Y4K4=";
   };
 
+  patches = [
+    # fix build w/ glibc-2.44
+    (fetchpatch {
+      url = "https://github.com/picolibc/picolibc/commit/11a46b6ed03c4dca64e0534435da9841e837b160.patch";
+      hash = "sha256-i1dKW1L5si0gf0/Sn4sU/BuIof778tvHgCCCY1TxMME=";
+    })
+  ];
+
   depsBuildBuild = lib.optionals canExecute [
     buildPackages.stdenv.cc
   ];
