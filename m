From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Sun, 27 Jul 2025 17:17:59 +0000
Message-ID: <428029.rc2234065809@nixpkgs.nixlore.dev>
In-Reply-To: <428029.rc2232139682@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev> <428029.rc2232139682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029#discussion_r2234065809
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -98,30 +93,36 @@ in
> [...]
> +      # Create suspend config
> +      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
> +        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
> +    };
>  
>    meta = {
> -    maintainers = pkgs.fw-fanctrl.meta.maintainers;
> +    maintainers = cfg.package.meta.maintainers;

Fair enough. My thought behind this was that it would just fetch the default package and set the maintainers correctly.
I opted maybe to explicitly set the maintains, since maintaining the package, doesn't mean the person wants to maintain the service and vice versa.
Would that would be fine with you too @Svenum? Maybe set it as an explicit commit? (the content isn't changed, just how it is set)
