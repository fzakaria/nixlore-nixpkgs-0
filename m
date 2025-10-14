From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add runGarbageCollection option
Date: Tue, 14 Oct 2025 20:54:19 +0000
Message-ID: <441565.rc2430437882@nixpkgs.nixlore.dev>
In-Reply-To: <441565.rc2428675920@nixpkgs.nixlore.dev>
References: <441565@nixpkgs.nixlore.dev> <441565.rc2428675920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441565#discussion_r2430437882
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,6 +206,12 @@ in
>            The options 'system.autoUpgrade.channel' and 'system.autoUpgrade.flake' cannot both be set.
>          '';
>        }
> +      {
> +        assertion = (cfg.runGarbageCollection -> config.nix.enable);
> +        message = ''
> +          The option 'system.autoUpgrade.runGarbageCollection = true' requires 'nix.enable = true'.

`nix.enable` does this yes: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-gc.nix#L86
