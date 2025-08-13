From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scs: add python3Packages.scs to passthru.tests
Date: Wed, 13 Aug 2025 19:28:12 +0000
Message-ID: <433462.patch.29f32e573118@nixpkgs.nixlore.dev>
In-Reply-To: <433462@nixpkgs.nixlore.dev>
References: <433462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433462/commits/29f32e5731188b90ffb6cf820282010a5c9360ff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index 418f8f15d833..a870e973f4aa 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -7,6 +7,7 @@
   gfortran,
   fixDarwinDylibNames,
   nix-update-script,
+  python3Packages,
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests.scs-python = python3Packages.scs;
   };
 
   meta = {
