From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy: Fix OMP_NUM_THREADS going 0
Date: Sat, 29 Nov 2025 13:37:20 +0000
Message-ID: <466269.patch.419305b55a32@nixpkgs.nixlore.dev>
In-Reply-To: <466269@nixpkgs.nixlore.dev>
References: <466269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466269/commits/419305b55a32739166ec15dc671452f5582f730f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If NIX_BUILD_CORES < 4:

  libgomp: Invalid value for environment variable OMP_NUM_THREADS: 0
---
 pkgs/development/python-modules/scipy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 16ae631686e4..b0b3d3f75b75 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -212,6 +212,10 @@ buildPythonPackage {
 
   preCheck = ''
     export OMP_NUM_THREADS=$(( $NIX_BUILD_CORES / 4 ))
+    if [ $OMP_NUM_THREADS -eq 0 ]; then
+      export OMP_NUM_THREADS=1
+    fi
+
     cd $out
   '';
 
