From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lammps: add `extraNativeBuildInputs` and remove cuda
Date: Wed, 15 Jul 2026 10:38:57 +0000
Message-ID: <542190.patch.4087fb315eee@nixpkgs.nixlore.dev>
In-Reply-To: <542190@nixpkgs.nixlore.dev>
References: <542190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542190/commits/4087fb315eee0ba69a97175b5b4c686964e3c272
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the following `pkgs/by-name/la/lammps-cuda/package.nix`:

```nix
{
  lib,
  lammps,
  cudaPackages,
  autoAddDriverRunpath,
}:

lib.lowPrio (
  lammps.override {
    packages = lammps.passthru.packages // {
      GPU = true;
    };
    extraCmakeFlags = {
      GPU_API = "cuda";
    };
    extraNativeBuildInputs = [
      cudaPackages.cudatoolkit
      autoAddDriverRunpath
    ];
  }
)
```

Got many `fatbin` compilation errors.

We do allow however any `extraNativeBuildInputs` to be added so users
can try anything they wish to.
---
 pkgs/by-name/la/lammps/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index df446f759588..4b23520c0002 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -45,6 +45,7 @@
   extraCmakeFlags ? { },
   # Extra `buildInputs` - meant for packages that require more inputs
   extraBuildInputs ? [ ],
+  extraNativeBuildInputs ? [ ],
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -68,10 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    # Although not always needed, it is needed if cmakeFlags include
-    # GPU_API=cuda, and it doesn't users that don't enable the GPU package.
-    autoAddDriverRunpath
   ]
+  ++ extraNativeBuildInputs
   ++ lib.optionals packages.PYTHON [
     python3
   ];
@@ -80,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit packages;
     inherit extraCmakeFlags;
     inherit extraBuildInputs;
+    inherit extraNativeBuildInputs;
   };
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
