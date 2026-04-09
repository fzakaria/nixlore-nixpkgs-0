From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.lightgbm: fix builds
Date: Thu, 09 Apr 2026 22:49:00 +0000
Message-ID: <507972.rc3061080430@nixpkgs.nixlore.dev>
In-Reply-To: <507972.rc3052481225@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev> <507972.rc3052481225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972#discussion_r3061080430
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

I added the `effectiveStdenv` override again, and linked to this thread as well as quoting some of it.
