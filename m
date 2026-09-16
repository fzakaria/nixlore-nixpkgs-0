From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 15:40:53 +0000
Message-ID: <563922.rc4027898809@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4027898809
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1157,10 +1174,21 @@ in
> [...]
> -      `useBootLoader` useless. You might want to disable one of those options.
> -    '';
> +    warnings =
> +      lib.optionals (!useVirtiofs) (
> +        lib.filter (s: s != "") (
> +          lib.mapAttrsToList (
> +            tag: share:
> +            lib.optionalString (share.cache != "always") ''

TIL that it's pretty awkward to write a warning like this, as it involves hardcoding the default value, and wouldn't detect situations where people explicitly set `cache = "always";`.

Would it be possible to look at `options` instead of `config` and actually check if the current value is a default or not?
