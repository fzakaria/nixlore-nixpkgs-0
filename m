From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.lightgbm: fix builds
Date: Wed, 08 Apr 2026 15:51:31 +0000
Message-ID: <507972.rc3052559001@nixpkgs.nixlore.dev>
In-Reply-To: <507972.rc3052481225@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev> <507972.rc3052481225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972#discussion_r3052559001
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -82,6 +82,9 @@ buildPythonPackage rec {
>        cudaPackages.cuda_cudart
>      ];
>  
> +  # build fails otherwise
> +  env.NVCC_APPEND_FLAGS = lib.optionalString cudaSupport "-std=c++14";

No, it's not sufficient, I applied this and the build fails with c++14 errors.
```
commit 76eb5254ebcbb2f5383e9c873c691e1f5ed5d3d9 (HEAD)
Author: Florian Klink <flokli@flokli.de>
Date:   Wed Apr 8 16:47:45 2026 +0100

    fixup! python3Packages.lightgbm: fix cuda build

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 3cb4d92453d9..3928e9305895 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -42,7 +42,10 @@
 assert gpuSupport -> !cudaSupport;
 assert cudaSupport -> !gpuSupport;
 
-buildPythonPackage rec {
+let
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+buildPythonPackage.override { stdenv = effectiveStdenv; } rec {
   inherit (pkgs.lightgbm)
     pname
     version
@@ -82,9 +85,6 @@ buildPythonPackage rec {
       cudaPackages.cuda_cudart
     ];
 
-  # build fails otherwise
-  env.NVCC_APPEND_FLAGS = lib.optionalString cudaSupport "-std=c++14";
-
   dependencies = [
     numpy
     scipy
```
I did the switch to `finalAttrs` though, pushed.
