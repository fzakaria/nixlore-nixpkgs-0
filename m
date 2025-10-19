From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Sun, 19 Oct 2025 13:11:18 +0000
Message-ID: <453196.rc2443306644@nixpkgs.nixlore.dev>
In-Reply-To: <453196.rc2443239541@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.rc2443239541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2443306644
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -101,14 +101,15 @@ in
> [...]
> -        ExecStart = utils.escapeSystemdExecArgs (
> -          [
> -            (lib.getExe' cfg.package cfg.scheduler)
> -          ]
> -          ++ cfg.extraArgs
> -        );
> +        ExecStart = ''
> +          ${pkgs.runtimeShell} -c 'exec ${cfg.package}/bin/''${SCX_SCHEDULER_OVERRIDE:-$SCX_SCHEDULER} ''${SCX_FLAGS_OVERRIDE:-$SCX_FLAGS}'

Yeah, that's understandable given the name.
