From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Tue, 10 Feb 2026 00:57:33 +0000
Message-ID: <488429.rc2785265059@nixpkgs.nixlore.dev>
In-Reply-To: <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r2785265059
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -62,6 +62,15 @@ in
>  
>    config = lib.mkIf cfg.enable {
>  
> +    warnings = lib.optional (cfg.powerUpCommands != "") ''
> +      powerManagement.powerUpCommands is deprecated due to it having unclear ordering semantics.
> +      It will be removed in NixOS 26.11.
> +      It is recommended to create an explicit systemd oneshot service instead,
> +      that is pulled in at the right time during the boot process.

The warning should also explain the interaction with sleep, not just bootup.
