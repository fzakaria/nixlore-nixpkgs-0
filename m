From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.lightgbm: fix builds
Date: Wed, 08 Apr 2026 17:47:49 +0000
Message-ID: <507972.rc3053161889@nixpkgs.nixlore.dev>
In-Reply-To: <507972.rc3052481225@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev> <507972.rc3052481225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972#discussion_r3053161889
X-GitHub-Login: SomeoneSerge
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

> the cuda stdenv doesn't fix having to tell nvcc to use stdc++14.

👍🏿 

> The effectiveStdenv hack seems to deal with picking up the correct libstdc++ and such, for example xgboost only wants to have this until this becomes unnecessary.

For picking up the right `(cc, libstdc++)`, and `override { stdenv = backendStdenv; }` is for preventing the other stdenv and its cc from leaking into the build. The latter is somewhat optional, but the leakage can result in, on one hand, in mixing object files from different cc releases ("works in practice but nobody offers guarantees"), and on the other in the hypothetical possibility that cuda tools use up wrong cc.

If lightgbm builds cuda kernel, it "should" conditionally override stdenv, so far s we don't have a better system to configure this transparently to individual packages...
