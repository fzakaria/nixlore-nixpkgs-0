From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_3.cccl: init at 13.3.3.3.1; cudaPackages_13_3.cuda_cccl: alias to cccl
Date: Thu, 11 Jun 2026 22:52:10 +0000
Message-ID: <528773.rc3399636636@nixpkgs.nixlore.dev>
In-Reply-To: <528773.patch.3fecd68e9db8@nixpkgs.nixlore.dev>
References: <528773@nixpkgs.nixlore.dev> <528773.patch.3fecd68e9db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528773#discussion_r3399636636
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cccl.nix b/pkgs/development/cuda-modules/packages/cccl.nix
> @@ -7,7 +7,7 @@
>  }:
>  buildRedist {
>    redistName = "cuda";
> -  pname = "cuda_cccl";
> +  pname = if cudaAtLeast "13.3" then "cccl" else "cuda_cccl";

Let's just start dropping all of these `cuda_` prefixes unconditionally, at least in `pname`s?
