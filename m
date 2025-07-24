From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 11:20:38 +0000
Message-ID: <427007.rc2228229860@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228229860
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +        ${lib.concatMapAttrsStringSep "\n" (name: value: ''export ${name}="${toString value}"'') env}
> +
> +        if [[ "$USER" == ${cfg.user} ]]; then
> +          exec ${cfg.package}/bin/peertube-runner "$@"
> +        else
> +          exec /run/wrappers/bin/sudo -u ${cfg.user} \
> +            --preserve-env=${lib.concatStringsSep "," (lib.attrNames env)} -- \
> +            ${cfg.package}/bin/peertube-runner "$@"

We have a function for generating such paths:

```suggestion
          exec ${lib.getExe' cfg.package "peertube-runner"} "$@"
        else
          exec /run/wrappers/bin/sudo -u ${cfg.user} \
            --preserve-env=${lib.concatStringsSep "," (lib.attrNames env)} -- \
            ${lib.getExe' cfg.package "peertube-runner"} "$@"
```

Doesn't really save time or space here though, so iunno if it's worth it…
