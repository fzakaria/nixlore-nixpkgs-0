From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Fri, 02 Jan 2026 22:01:33 +0000
Message-ID: <476361.rc2658459465@nixpkgs.nixlore.dev>
In-Reply-To: <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev> <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#discussion_r2658459465
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -114,6 +114,27 @@ in
> [...]
> +        default = [ ];
> +        description = ''
> +          List of derivations that will cause an auto-reboot when changed when
> +          {option}`system.autoUpgrade.allowReboot` is set to true.
> +        '';
> +        defaultText = lib.literalExpression ''
> +          [
> +            (config.system.build.initialRamdisk or null)

nit: I think I wouldn't bother with the `or null`s - the module is defined to work only for non-containers anyway
