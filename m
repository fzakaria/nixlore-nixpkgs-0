From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: use systemd-notify, use watchdog
Date: Sun, 07 Sep 2025 22:56:40 +0000
Message-ID: <440644.rc2328879802@nixpkgs.nixlore.dev>
In-Reply-To: <440644.rc2328878465@nixpkgs.nixlore.dev>
References: <440644@nixpkgs.nixlore.dev> <440644.rc2328878465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440644#discussion_r2328879802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -890,12 +890,13 @@ in
> [...]
> -        Type = "simple";
> +        Type = "notify";
>          User = cfg.user;
>          Group = cfg.group;
>          WorkingDirectory = cfg.stateDir;
>          ExecStart = "${exe} web --pid /run/gitea/gitea.pid";
>          Restart = "always";
> +        WatchdogSec = 30;

This was failing due to my OIDC provider being down...
