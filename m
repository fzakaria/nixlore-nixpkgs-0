From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildCrystalPackage: set CRYSTAL_WORKERS to NIX_BUILD_CORES
Date: Mon, 07 Sep 2026 02:40:41 +0000
Message-ID: <560752.patch.4ffea8eb9152@nixpkgs.nixlore.dev>
In-Reply-To: <560752@nixpkgs.nixlore.dev>
References: <560752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560752/commits/4ffea8eb9152ab3597c62f6a34f81ba173d79c20
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crystal runs CPU detection to figure out worker count if not explicitly
set. This detection code has a bug and errors on machines with >= 128
CPUs, since it uses an 8 bit integer for counting CPUs. Large CPU counts
do work if the CPU detection code is skipped. This sets CRYSTAL_WORKERS
to NIX_BUILD_CORES to avoid the CPU detection code.

Assisted-by: Codex (GPT-5.6 Sol)
---
 pkgs/development/compilers/crystal/build-package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 3ddc9423d52d..fdf3effd4bd8 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -115,6 +115,11 @@ stdenv.mkDerivation (
     }
     // (args.env or { });
 
+    preConfigure = ''
+      export CRYSTAL_WORKERS="''${CRYSTAL_WORKERS:-$NIX_BUILD_CORES}"
+    ''
+    + (args.preConfigure or "");
+
     inherit enableParallelBuilding;
     strictDeps = true;
     buildInputs =
