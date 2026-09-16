From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 18:57:46 +0000
Message-ID: <563922.rc4029696569@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4029696569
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

Please don't add warnings like this. I find this super hard to read and thus it will likely bit rot. This module used to be full of over-eager assertions and assumptions. That was and still is one of the reasons its so hard to maintain.
