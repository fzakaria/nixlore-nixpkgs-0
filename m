From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Fri, 02 Jan 2026 22:17:39 +0000
Message-ID: <476361.rc2658474783@nixpkgs.nixlore.dev>
In-Reply-To: <476361.rc2658459465@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev> <476361.rc2658459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#discussion_r2658474783
X-GitHub-Login: r-vdp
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

Yes, I took them out in the actual value below, but didn't see that they were also repeated here. I'll take those out too.
