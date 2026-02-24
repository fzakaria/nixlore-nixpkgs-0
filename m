From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia open module automatically opts into kernel parameter nvidia.NVreg_OpenRmEnableUnsupportedGpus=1
Date: Tue, 24 Feb 2026 10:00:45 +0000
Message-ID: <438930.c3950493456@nixpkgs.nixlore.dev>
In-Reply-To: <438930@nixpkgs.nixlore.dev>
References: <438930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438930#issuecomment-3950493456
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /*
>  * Option: OpenRmEnableUnsupportedGpus
>  *
>  * This option to require opt in for use of Open RM on non-Data Center
>  * GPUs is deprecated and no longer required. The kernel module parameter
>  * is left here, though ignored, for backwards compatibility.
>  */
> #define __NV_OPENRM_ENABLE_UNSUPPORTED_GPUS OpenRmEnableUnsupportedGpus
> 
> [NVIDIA/open-gpu-kernel-modules@`550.78`/kernel-open/nvidia/nv-reg.h#L771-L778](https://github.com/NVIDIA/open-gpu-kernel-modules/blob/550.78/kernel-open/nvidia/nv-reg.h?rgh-link-date=2026-02-22T02%3A04%3A43.000Z#L771-L778)
> 
> The deprecation comment is added in 2023. Is the parameter still in effect?

Indeed, the latest docs don't mention the parameter anymore.

Could add a `lib.versionAtLeast` here: https://github.com/NixOS/nixpkgs/blob/b3e311e12bee3df87586e37b78e42ccef943d492/nixos/modules/hardware/video/nvidia.nix#L673
