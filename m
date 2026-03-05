From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 05 Mar 2026 21:35:16 +0000
Message-ID: <496325.rc2892452392@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2892452392
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,295 @@
> [...]
> +                  fi
> +                '')
> +              ];
> +              ExecStart = lib.mkForce "${cfg.package}/bin/forgejo-runner daemon --config ${configFile}";
> +              SupplementaryGroups = optionals wantsDocker [ "docker" ] ++ optionals wantsPodman [ "podman" ];
> +            }
> +            // optionalAttrs (instance.tokenFile != null) {
> +              EnvironmentFile = instance.tokenFile;

Could we do this with a `LoadCredential` since we're only using it (I think) in the `ExecStartPre` and do something like `--token "$(cat tokenfile)"` [or something maybe less hacky than a subshell to cat a file]? I don't think there's a need to have the `$TOKEN` in the env for the `ExecStart` part since it's using the fetched token in `$INSTANCE_DIR/.runner`.
