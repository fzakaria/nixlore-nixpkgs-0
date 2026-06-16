From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_3.cccl: init at 13.3.3.3.1; cudaPackages_13_3.cuda_cccl: alias to cccl
Date: Tue, 16 Jun 2026 02:02:47 +0000
Message-ID: <528773.rc3417682867@nixpkgs.nixlore.dev>
In-Reply-To: <528773.rc3399636636@nixpkgs.nixlore.dev>
References: <528773@nixpkgs.nixlore.dev> <528773.rc3399636636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528773#discussion_r3417682867
X-GitHub-Login: ConnorBaker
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

`pname` should match the name of the file since we're effectively doing by-name.
IIRC NVIDIA also has requirements around the names given to packages in various ecosystems (e.g., Debian/RHEL), so we can't (I think) arbitrarily rename them.
