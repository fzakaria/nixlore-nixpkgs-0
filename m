From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Wed, 07 Jan 2026 00:16:18 +0000
Message-ID: <453196.rc2666662815@nixpkgs.nixlore.dev>
In-Reply-To: <453196.rc2658944826@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.rc2658944826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2666662815
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -101,14 +101,15 @@ in
> [...]
> +        ExecStart = ''
> +          ${pkgs.runtimeShell} -c 'exec ${cfg.package}/bin/''${SCX_SCHEDULER_OVERRIDE:-$SCX_SCHEDULER} ''${SCX_FLAGS_OVERRIDE:-$SCX_FLAGS}'
> +        '';
>          Restart = "on-failure";
>        };
> +      environment = {
> +        SCX_SCHEDULER = cfg.scheduler;
> +        SCX_FLAGS = lib.escapeShellArgs cfg.extraArgs;

Based on practices observed in other open-source projects, I believe the example for `extraArgs` should be amended.
