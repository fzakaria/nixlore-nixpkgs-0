From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchutils: enable parallel building
Date: Wed, 26 Aug 2026 19:56:27 +0000
Message-ID: <556821.patch.284992df3d1e@nixpkgs.nixlore.dev>
In-Reply-To: <556821@nixpkgs.nixlore.dev>
References: <556821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556821/commits/284992df3d1e1a472d52581c69d91850d4b1860b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel building was disabled in 91b63fa2086a (patchutils: disable
parallel build, 2022-02-02) / #157264 because it caused tests to fail,
but (a) I don't see that behaviour after twenty rebuilds of all three
patchutils packages using 20 cores and (b) I'd expect the flag that
would have made a difference is `enableParallelChecking`.
---
 pkgs/tools/text/patchutils/generic.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index 8d97eb12a7c2..c42cc5be4d63 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -23,9 +23,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ perl ] ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
 
-  # tests fail when building in parallel
-  enableParallelBuilding = false;
-
   preConfigure = ''
     export PERL=${perl.interpreter}
   '';
