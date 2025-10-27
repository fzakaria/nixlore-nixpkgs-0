From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Mon, 27 Oct 2025 15:07:53 +0000
Message-ID: <456076.rc2466047482@nixpkgs.nixlore.dev>
In-Reply-To: <456076.rc2465958016@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev> <456076.rc2465958016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#discussion_r2466047482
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

> Moving that check into a `mkIf` will continue to break readOnlyPkgs, right? And how is `config` relying on `options` an infrec?

`isDefined` should depend on `config`. Otherwise it wouldn't know if it's defined.
