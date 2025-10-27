From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Mon, 27 Oct 2025 14:42:53 +0000
Message-ID: <456076.rc2465958016@nixpkgs.nixlore.dev>
In-Reply-To: <456076.patch.37f37f59b59d@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev> <456076.patch.37f37f59b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#discussion_r2465958016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
> @@ -7,9 +7,14 @@
> [...]
> -    ) (lib.mkDefault config.hardware.facter.report.system);
> -  };
> +  nixpkgs =
> +    lib.optionalAttrs
> +      (
> +        !(options ? virtualisation.test)
> +        && config.hardware.facter.report.system or null != null
> +        && !options.nixpkgs.pkgs.isDefined

How does this actually work? Is this not creating some kind of infinite recursion because it does:
```
config.nixpkgs = <assignment>
```
but
```
options.nixpkgs.pkgs.isDefined
```
is accessing the same.
