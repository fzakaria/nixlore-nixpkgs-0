From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Wed, 07 Jan 2026 14:16:15 +0000
Message-ID: <447752.rc2668632068@nixpkgs.nixlore.dev>
In-Reply-To: <447752.rc2668254535@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.rc2668254535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2668632068
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -512,6 +512,12 @@ lib.makeOverridable (
>            find -empty -type d -delete
>          '';
>  
> +        preFixup = lib.optionalString (kernelConf.target == "vmlinux") ''
> +          stripDebugList+=(
> +            vmlinux
> +          )

What do you think makes sense as a condition for the stripping here? I now have "if `donStrip` shell var isn't set / empty, and `$out/vmlinux` exists, strip its debug symbols", in case one gets installed with a config target that isn't `vmlinux`. Does that sound alright?

(untested rn, building this on hardware takes a day, and kernel cross is borked for python & splicing reasons afaict)
