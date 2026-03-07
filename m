From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: add dc_580 and dc_590 drivers
Date: Sat, 07 Mar 2026 11:41:57 +0000
Message-ID: <496834.rc2899567283@nixpkgs.nixlore.dev>
In-Reply-To: <496834.patch.680f6c90b143@nixpkgs.nixlore.dev>
References: <496834@nixpkgs.nixlore.dev> <496834.patch.680f6c90b143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496834#discussion_r2899567283
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -493,7 +493,7 @@ in
>          nvidia_x11_production = nvidiaPackages.production;
>          nvidia_x11_vulkan_beta = nvidiaPackages.vulkan_beta;
>          nvidia_dc = nvidiaPackages.dc;
> -        nvidia_dc_535 = nvidiaPackages.dc_535;
> +        nvidia_dc_legacy535 = nvidiaPackages.dc_legacy_535;

`nvidia_dc_535` would need to be added to the removed aliases.

I'd personally also choose to not add new aliases to the module list, `kernelPackages.nvidiaPackages.dc_legacy_535` isnt worse than `kernelPackages.nvidia_dc_legacy535` and hydra isn't building these anyway.
