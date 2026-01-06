From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Tue, 06 Jan 2026 17:38:09 +0000
Message-ID: <453196.rc2665714932@nixpkgs.nixlore.dev>
In-Reply-To: <453196.rc2658944826@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.rc2658944826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2665714932
X-GitHub-Login: eljamm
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

You're right, that this breaks `--foobar 123` and therefore the [extraArgs example](https://search.nixos.org/options?channel=unstable&show=services.scx.extraArgs&query=scx), but `[ "--foobar" "123" ]` still works. Do you think we should modify the example or should we perhaps compose args in a different way?
