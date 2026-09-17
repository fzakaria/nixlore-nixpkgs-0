From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Thu, 17 Sep 2026 14:36:25 +0000
Message-ID: <563922.rc4038090129@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029696569@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029696569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4038090129
X-GitHub-Login: jfly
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

I agree with @fricklerhandwerk. We're not trying to paper over quirks in virtiofsd, we're trying to help users understand that sometimes we use virtiofsd and sometimes we use 9p, and they don't have the same features/knobs.

This might be clearer if we added an explicit option for choosing between virtiofsd/9p and protocol specific knobs (such as virtiofsd's `cache` setting) were moved down into a protocol specific sections.

That said, I don't know that reworking the module options is actually a good use of time. I'd prefer that we try to eliminate the 9p codepath entirely (why can't we use virtiofs on darwin? edit: sounds like it might be possible with some elbow grease: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5645161985).

None of this is meant to be blocking comments: I'd prefer we land something similar to the diff @fricklerhandwerk already has, with or without the assertion being discussed.
