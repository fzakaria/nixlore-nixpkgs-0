From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Tue, 10 Feb 2026 00:53:27 +0000
Message-ID: <488429.rc2785255488@nixpkgs.nixlore.dev>
In-Reply-To: <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r2785255488
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -81,6 +81,21 @@ in
>        serviceConfig.Type = "oneshot";
>      };
>  
> +    systemd.services.post-boot = {

How do we want this service to interact with `switch-to-configuration switch`? As is, it will be restarted when it changes, which is new behavior. Should we do `restartIfChanged = false;`?
