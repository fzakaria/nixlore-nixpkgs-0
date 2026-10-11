From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 11 Oct 2026 22:56:47 +0000
Message-ID: <438725.rc4243603030@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4243603030
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,217 @@
> [...]
> +        path = [
> +          pkgs.git
> +          pkgs.bash
> +        ]
> +        ++ cfg.extraPackages;
> +        restartTriggers = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +        environment =
> +          (lib.mapAttrs (name: _: "${credentialDirectory}/${name}") cfg.credentials) // cfg.environment;

```suggestion
        environment =
          (lib.mapAttrs (name: _: "%d/${name}") cfg.credentials) // cfg.environment;
```

> In addition to the $CREDENTIALS_DIRECTORY environment variable passed to the service processes the %d specifier in unit files resolves to the service’s credential directory.[^1]


[^1]: https://systemd.io/CREDENTIALS/
