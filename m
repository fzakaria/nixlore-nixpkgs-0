From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.vtk: drop wslink dependency
Date: Thu, 23 Jul 2026 18:09:57 +0000
Message-ID: <544946.patch.f0986b52824b@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/f0986b52824b368ff308db1dda8e234fc3a753f1
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wslink is an optional dependency of vtk.
See also https://github.com/Kitware/wslink/pull/165#issuecomment-3769609059.
---
 pkgs/development/libraries/vtk/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 2c55cb56a380..536499f718aa 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -227,7 +227,6 @@ stdenv.mkDerivation (finalAttrs: {
         with python3Packages;
         [
           numpy
-          wslink
           matplotlib
         ]
         ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
