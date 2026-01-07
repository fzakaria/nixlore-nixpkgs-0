From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Wed, 07 Jan 2026 13:15:57 +0000
Message-ID: <447752.rc2668407506@nixpkgs.nixlore.dev>
In-Reply-To: <447752.rc2668254535@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.rc2668254535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2668407506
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

Hmm… Okay well, this approach didn't seem to work anyway, so I'll replace this with a manual `strip -S -p $out/vmlinux` call ig¹.

(there is supposedly hardware / software out there that cannot handle the size of an unstripped vmlinux, and new world macs need a special boot partition similar to an ESP, so 300MB+ kernels would hurt quite alot there)

¹: oh, i seem to be changing the wrong file… need to adjust this in `build.nix`, not (just) `manual-config.nix`… it'd strip `vmlinux` in all outputs though, so i'll be doing a manual strip anyway.
