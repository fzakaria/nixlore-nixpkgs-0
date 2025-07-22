From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflowWithCuda: move assert to meta.broken
Date: Tue, 22 Jul 2025 06:23:51 +0000
Message-ID: <427354.patch.5e85bd117d65@nixpkgs.nixlore.dev>
In-Reply-To: <427354@nixpkgs.nixlore.dev>
References: <427354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427354/commits/5e85bd117d65b9d1d59896a9726061cfa31830e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.broken` can be caught nicely by CI when running attrpath
generation for Eval. `assert` can not and requires ugly workarounds.

They both do the same for the user, though. Thus using the former.

(cherry picked from commit 1c4ffa79948de15f78019a4700ef24632f45a586)
---
 pkgs/development/python-modules/tensorflow/bin.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 4057bfea3be7..797c323cab37 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -46,9 +46,6 @@
 # - the source build is currently brittle and not easy to maintain
 # - the source build doesn't work on NVIDIA Jetson platforms
 
-# unsupported combination
-assert !(stdenv.hostPlatform.isDarwin && cudaSupport);
-
 let
   packages = import ./binary-hashes.nix;
   inherit (cudaPackages) cudatoolkit cudnn;
@@ -233,5 +230,7 @@ buildPythonPackage rec {
       abbradar
     ];
     badPlatforms = [ "x86_64-darwin" ];
+    # unsupported combination
+    broken = stdenv.hostPlatform.isDarwin && cudaSupport;
   };
 }
