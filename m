From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fenics-dolfinx: remove nativeCheckInputs pytest-xdist
Date: Mon, 21 Jul 2025 12:43:02 +0000
Message-ID: <427134.patch.5859e3341c01@nixpkgs.nixlore.dev>
In-Reply-To: <427134@nixpkgs.nixlore.dev>
References: <427134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427134/commits/5859e3341c0138c95ab19a7892d04a01d60071f6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.fenics-dolfinx uses JIT to run programs compiled from C
sources, which may have name collisions during parallel testing. This
can lead to failures when using pytest-xdist.
---
 pkgs/development/python-modules/fenics-dolfinx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
index 158cf7dec173..7aa04a253fe5 100644
--- a/pkgs/development/python-modules/fenics-dolfinx/default.nix
+++ b/pkgs/development/python-modules/fenics-dolfinx/default.nix
@@ -32,7 +32,6 @@
   # nativeCheckInputs
   scipy,
   matplotlib,
-  pytest-xdist,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
   mpiCheckPhaseHook,
@@ -108,7 +107,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     scipy
     matplotlib
-    pytest-xdist
     pytestCheckHook
     writableTmpDirAsHomeHook
     mpiCheckPhaseHook
