From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 06:55:10 +0000
Message-ID: <437073.rc2446907259@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2446907259
X-GitHub-Login: TheRealGramdalf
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

I moved this to a warning from assertion, but I'm not sure if there's some weird scenario in which it could get triggered intentionally - maybe with podman and docker compatibility or the like? The idea behind it was simply a nudge in case a user forgets to enable something, as I know I've done plenty of times. It also catches the case where the `docker` group is not defined under `users.groups`, since `supplementaryGroups` is part of systemd and only checked when the unit starts. I just don't want to introduce a warning that can't be disabled which gets triggered by a legitimate use case.
