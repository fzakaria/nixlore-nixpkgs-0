From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add runGarbageCollection option
Date: Tue, 14 Oct 2025 10:33:03 +0000
Message-ID: <441565.rc2428675920@nixpkgs.nixlore.dev>
In-Reply-To: <441565.patch.af0d1d900bf2@nixpkgs.nixlore.dev>
References: <441565@nixpkgs.nixlore.dev> <441565.patch.af0d1d900bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441565#discussion_r2428675920
X-GitHub-Login: raboof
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

Do I understand correctly that that makes the `nix-gc.service` service appear? Might be nice to mention that.
