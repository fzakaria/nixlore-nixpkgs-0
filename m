From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Fri, 25 Sep 2026 13:55:57 +0000
Message-ID: <563922.rc4105216924@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4105216924
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,25 @@ in
> [...]
> +            type = types.nullOr (
> +              types.enum [
> +                "auto"
> +                "always"
> +                "metadata"
> +                "never"
> +              ]
> +            );

Don't make this type nullable. Just let it be an enum with "auto" as the default. Then using this value in the virtiofsd invocation also becomes trivial (and most importantly actually works).
