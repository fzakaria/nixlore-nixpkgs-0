From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] azimuth: 1.0.3 -> 1.0.4
Date: Tue, 02 Jun 2026 18:17:03 +0000
Message-ID: <527242.patch.56ed81e5067d@nixpkgs.nixlore.dev>
In-Reply-To: <527242@nixpkgs.nixlore.dev>
References: <527242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527242/commits/56ed81e5067d792e9f693be7cddb9a3c4ffd7ccb
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azimuth: migrate from SDL to SDL2
---
 pkgs/by-name/az/azimuth/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
index ab5634674e8e..ffa28ad915c6 100644
--- a/pkgs/by-name/az/azimuth/package.nix
+++ b/pkgs/by-name/az/azimuth/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libGL,
   SDL2,
-  which,
   pkg-config,
+  libGL,
+  which,
   installTool ? false,
 }:
 
@@ -33,8 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
-
   makeFlags = [
     "BUILDTYPE=release"
     "PREFIX=${placeholder "out"}"
