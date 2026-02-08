From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Sun, 08 Feb 2026 22:28:58 +0000
Message-ID: <488429.rc2779955937@nixpkgs.nixlore.dev>
In-Reply-To: <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r2779955937
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -81,14 +90,25 @@ in
>        serviceConfig.Type = "oneshot";
>      };
>  
> +    systemd.services.post-boot = {
> +      description = "Post-boot Actions";
> +      # It's not well defined at what point in the bootup sequence this should run
> +      # we should eventually just remove this.
> +      after = [ "multi-user.target" ];

This needs to be removed now.

```suggestion
```
