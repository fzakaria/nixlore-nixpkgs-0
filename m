From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Thu, 17 Sep 2026 10:31:13 +0000
Message-ID: <563922.rc4035774619@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029696569@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029696569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4035774619
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1157,10 +1176,20 @@ in
> [...]
> +        lib.foldlAttrs (
> +          acc: tag: share:
> +          acc
> +          ++ lib.optional (share.cache != null) ''
> +            `virtualisation.sharedDirectories.${tag}.cache` is set but has no effect: virtiofs is only used on Linux hosts.
> +          ''
> +        ) [ ] cfg.sharedDirectories
> +      )

I pushed the changes as requested, even though I respectfully disagree that the spirit of RFC 42 applies here. 

The case handling is imposed exclusively by our local semantics of accommodating different platforms. Arguably we should aim to prevent people running into the sharp edges of these Nixpkgs-specifics. Right now the only measure in that regard is one sentence of option documentation.

I understand that the original move to virtiofs had a deliberate component of somewhat degrading user experience outside of Linux, which I can agree with all things considered. I also understand that adding more module logic means maintenance overhead (already due to reviewing). But again, as a user I would like the [software to do work](https://nixos.org/governance/#community-values-automation) for me, and I'm willing to put in the effort to help with that. It's a trade-off! In my opinion some extra care would have limited cost and be sensible for making a Nix-imposed sad path less painful.

Just for the record. Would be happy to get this merged.
