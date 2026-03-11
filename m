From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchcodec: inherit cudaSupport from torch
Date: Wed, 11 Mar 2026 00:09:54 +0000
Message-ID: <498205.rc2915157147@nixpkgs.nixlore.dev>
In-Reply-To: <498205.rc2913628404@nixpkgs.nixlore.dev>
References: <498205@nixpkgs.nixlore.dev> <498205.rc2913628404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498205#discussion_r2915157147
X-GitHub-Login: ConnorBaker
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

It's... ugh. I mean it's fine, but it's not great. It doesn't make sense to have it when `torch` doesn't have it and it doesn't make sense that `torch` wouldn't have it but `torchcodec` would.
