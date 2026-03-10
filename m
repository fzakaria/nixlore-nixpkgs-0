From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchcodec: inherit cudaSupport from torch
Date: Tue, 10 Mar 2026 21:57:59 +0000
Message-ID: <498205.rc2914702953@nixpkgs.nixlore.dev>
In-Reply-To: <498205.rc2913628404@nixpkgs.nixlore.dev>
References: <498205@nixpkgs.nixlore.dev> <498205.rc2913628404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498205#discussion_r2914702953
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -21,7 +19,8 @@
>    pytestCheckHook,
>    torchvision,
>  
> -  cudaSupport ? config.cudaSupport,
> +  cudaSupport ? torch.cudaSupport,
> +  cudaPackages,

This is the current convention for downstream torch packages, `whisperx` `vllm` `torchaudio` `skrl` `pytorch3d` all do it.

It doesn't make any sense to add cudaSupport to torch-packages when `torch` itself doesn't have it.
