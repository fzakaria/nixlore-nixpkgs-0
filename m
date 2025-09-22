From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add runGarbageCollection option
Date: Mon, 22 Sep 2025 20:25:53 +0000
Message-ID: <441565.rc2370223621@nixpkgs.nixlore.dev>
In-Reply-To: <441565.rc2356500615@nixpkgs.nixlore.dev>
References: <441565@nixpkgs.nixlore.dev> <441565.rc2356500615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441565#discussion_r2370223621
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -218,6 +227,7 @@ in
>  
>        restartIfChanged = false;
>        unitConfig.X-StopOnRemoval = false;
> +      unitConfig.OnSuccess = lib.optional cfg.runGarbageCollection "nix-gc.service";

thanks. should be fixed now
