From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Sun, 19 Oct 2025 11:07:30 +0000
Message-ID: <453196.rc2443255263@nixpkgs.nixlore.dev>
In-Reply-To: <453196.rc2443239541@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.rc2443239541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2443255263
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

I don't have any issues setting bash explicitly, but I see that the [documentation uses `runtimeshell`](https://github.com/NixOS/nixpkgs/blob/3afacfcb4edee886a6737f37beadd2ddb75d92f6/nixos/doc/manual/development/writing-modules.chapter.md?plain=1#L188) and it's apparently [used for modular services](https://github.com/NixOS/nixpkgs/blob/6f4b98990584800e37a839f3c7ad5ff6cd626375/nixos/modules/system/service/README.md?plain=1#L139) as well. So I'm wondering, would not using `runtimeshell` present issues?

Also, don't know under which circumstances this would be different, but [`runtimeShell` defaults to bash](https://github.com/NixOS/nixpkgs/blob/6f4b98990584800e37a839f3c7ad5ff6cd626375/pkgs/top-level/all-packages.nix#L4381-L4382).
