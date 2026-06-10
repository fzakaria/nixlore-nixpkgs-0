From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchcodec: respect torch.cudaCapabilities
Date: Wed, 10 Jun 2026 14:21:18 +0000
Message-ID: <530330.rc3389079954@nixpkgs.nixlore.dev>
In-Reply-To: <530330.patch.887d12e84577@nixpkgs.nixlore.dev>
References: <530330@nixpkgs.nixlore.dev> <530330.patch.887d12e84577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530330#discussion_r3389079954
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -99,6 +99,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
>  
>      ENABLE_CUDA = cudaSupport;
>    }
> +  // lib.optionalAttrs cudaSupport {
> +    TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
> +  }

Could've been `gpuTargetString` unconditional, I guess
