From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Thu, 17 Sep 2026 06:01:47 +0000
Message-ID: <563922.rc4033677567@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029696569@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029696569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4033677567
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

I originally considered making the entire option's existence dependent on `useVirtiofs`, then it would simply not evaluate meaningless configuration, but that seemed like too drastic. But how else should users rely on the thing if there's no programmatic consistency check and appropriate feedback?

As a user of modules, most of my interaction time is sunk into reading the source when I don't have a mental model of how it would behave. Right now at the surface it's not evident at all that virtiofs is only used under certain conditions, especially if one doesn't know any details about the underlying technology – which arguably shouldn't be necessary just to spin up a VM!

What's your preferred way of making invalid state unrepresentable here?
