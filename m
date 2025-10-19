From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Sun, 19 Oct 2025 10:23:57 +0000
Message-ID: <453196.rc2443239541@nixpkgs.nixlore.dev>
In-Reply-To: <453196.patch.6316b883f1f4@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.patch.6316b883f1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2443239541
X-GitHub-Login: JohnRTitor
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

```suggestion
          ${pkgs.bash} -c 'exec ${cfg.package}/bin/''${SCX_SCHEDULER_OVERRIDE:-$SCX_SCHEDULER} ''${SCX_FLAGS_OVERRIDE:-$SCX_FLAGS}'
```

I would just use bash for consistency and reproducibility of issues.
