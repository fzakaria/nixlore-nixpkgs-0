From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 05 Mar 2026 22:46:59 +0000
Message-ID: <496325.rc2892784118@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc2892452392@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc2892452392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2892784118
X-GitHub-Login: adamcstephens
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

Yeah, LoadCredential has some benefits including not needing to be owned by the right user. I agree we should switch this. Especially since it's job is its own dynamic user now.
