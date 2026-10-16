From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: 10.0-unstable-2025-12-11 -> 10.0.0-rc1
Date: Fri, 16 Oct 2026 21:29:34 +0000
Message-ID: <574517.rc4299520192@nixpkgs.nixlore.dev>
In-Reply-To: <574517.rc4292028769@nixpkgs.nixlore.dev>
References: <574517@nixpkgs.nixlore.dev> <574517.rc4292028769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574517#discussion_r4299520192
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -27,18 +27,18 @@
> [...]
> +  enableRemote ? false,
>    enableShark ? true,
> -  enableSAR ? true,
> -  enableSegmentation ? true,
> -  enableStereoProcessing ? true,
> +  enableSAR ? false,
> +  enableSegmentation ? false,
> +  enableStereoProcessing ? false,

Thanks @autra for the questions.

> What's the difference in output size with everything activated vs everything deactivated? 

1. For otb: 10.0-ustable-2025-12-11 (all module on)

-    Closure size:	3681.65 MiB ([history](https://hydra.nixos.org/job/nixos/staging-next/nixpkgs.otb.x86_64-linux#tabs-charts))
- Output size:	133.65 MiB ([history](https://hydra.nixos.org/job/nixos/staging-next/nixpkgs.otb.x86_64-linux#tabs-charts))

2. For otb: 10.0.0-rc1 (all module off)

- Closure size: 3610.72 MiB
- Output size: 61.54 MiB

> In build-time?

On my local machine (x86_64), it takes about (with --cores 4 --max jobs 1):
- With all modules enabled: 38 mins
- With modules disabled: 22m

Hydra seems to take about [2hr 42min](https://hydra.nixos.org/build/349280744) for aarch64 build compared to [1hr 22min](https://hydra.nixos.org/build/349316425) for x86_64 build.  

I believe with only core modules it would build slightly faster compared to all the modules enabled.
