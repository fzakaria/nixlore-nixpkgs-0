From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] openblas: add flint and R to tests
Date: Sat, 07 Mar 2026 09:02:02 +0000
Message-ID: <497493.patch.f0210e2e2762@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493/commits/f0210e2e2762bd5362d0b8bbecd89987e35263c9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 89a6e3a4a90b..8c18637c811f 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -32,10 +32,12 @@
 
   # for passthru.tests
   ceres-solver,
+  flint,
   giac,
   octave,
   opencv,
   python3,
+  R,
   openmp ? null,
   testers,
 }:
@@ -331,9 +333,11 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (python3.pkgs) numpy scipy scikit-learn;
     inherit
       ceres-solver
+      flint
       giac
       octave
       opencv
+      R
       ;
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
