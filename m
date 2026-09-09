From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xgboost: modernize, remove use of `cudatoolkit`
Date: Wed, 09 Sep 2026 15:19:15 +0000
Message-ID: <561363.rc3970090800@nixpkgs.nixlore.dev>
In-Reply-To: <561363.rc3969862199@nixpkgs.nixlore.dev>
References: <561363@nixpkgs.nixlore.dev> <561363.rc3969862199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561363#discussion_r3970090800
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
> @@ -62,15 +63,19 @@ effectiveStdenv.mkDerivation rec {
> [...]
>  
>    buildInputs = [
>      gtest
>    ]
> -  ++ lib.optional cudaSupport cudaPackages.cudatoolkit
> -  ++ lib.optional cudaSupport cudaPackages.cuda_cudart
> -  ++ lib.optional ncclSupport cudaPackages.nccl;
> +  ++ lib.optionals cudaSupport [

ah right. didnt try darwin. thanks
