From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx: support temporarily overriding scheduler
Date: Wed, 07 Jan 2026 22:00:38 +0000
Message-ID: <453196.rc2670207189@nixpkgs.nixlore.dev>
In-Reply-To: <453196.rc2658944826@nixpkgs.nixlore.dev>
References: <453196@nixpkgs.nixlore.dev> <453196.rc2658944826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2670207189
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

I'd be happy to change the example, but I'm wondering if we can [make do without escaping](https://github.com/NixOS/nixpkgs/pull/477882), altogether. From my tests, it doesn't seem to be necessary.
