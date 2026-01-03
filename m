From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Sat, 03 Jan 2026 14:15:57 +0000
Message-ID: <453196.rc2658944826@nixpkgs.nixlore.dev>
In-Reply-To: <453196.patch.6316b883f1f4@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.patch.6316b883f1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2658944826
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

`lib.escapeShellArgs`

This breaks the configurable argument, e.g. `--foobar 123`

`SCX_FLAGS = "'--foobar 123'"`

> error: unexpected argument ''--foobar' found
> Usage: scx_flash [OPTIONS]
> For more information, try '--help'.
