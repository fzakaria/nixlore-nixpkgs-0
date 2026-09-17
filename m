From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Thu, 17 Sep 2026 08:47:19 +0000
Message-ID: <563922.rc4034868429@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029696569@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029696569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4034868429
X-GitHub-Login: nikstur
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

> What's your preferred way of making invalid state unrepresentable here?

As distro maintainers sometimes we just cannot. We've had this discussion in Nixpkgs over and over already and we've decided in RFC-42 that its often a better trade-off to not pre-valdiate everything in Nix but instead just pass options through to improve maintainability. That's what I'm asking of you here.
