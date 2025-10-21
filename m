From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 11:31:05 +0000
Message-ID: <437073.rc2447802517@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2446907259@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2446907259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2447802517
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +          )
> +        }
> +      ''
> +      ++
> +        optional (builtins.elem "docker" cfg.supplementaryGroups -> config.virtualisation.docker.enable)
> +          ''
> +            'services.traefik.supplementaryGroups' contains the 'docker' group, but 'services.docker' is not enabled.
> +          '';

Frankly I cannot think of a reason why someone would have the `docker` user without the actual docker service enabled. If there is, someone will open an issue. It's fine to keep this warning for now.
