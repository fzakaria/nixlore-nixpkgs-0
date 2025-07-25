From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Fri, 25 Jul 2025 22:52:48 +0000
Message-ID: <428029.rc2232139682@nixpkgs.nixlore.dev>
In-Reply-To: <428029.patch.15ad26705be8@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev> <428029.patch.15ad26705be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029#discussion_r2232139682
X-GitHub-Login: 0x4A6F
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

Maintainers shouldn't refer `cfg.package.meta.maintainers`.
