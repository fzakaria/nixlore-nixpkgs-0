From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 20 Jul 2026 19:08:18 +0000
Message-ID: <529621.rc3616861356@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3414002735@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3414002735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3616861356
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,476 @@
> [...]
> +        ];
> +        wantedBy = [
> +          "multi-user.target"
> +        ];
> +        environment = {
> +          HOME = "/var/lib/forgejo-runner/${name}";
> +        }
> +        // optionalAttrs (instance.isDockerRunner && hasPodman) {

We have `cfg.runtimes` now and the `:docker` assertion shuts up if at least `cfg.runtimes.docker` or `cfg.runtimes.podman` is explicitly set by the user, which overrides our dynamic default based on label-discovery.

For Podman, I removed `systemd.services.forgejo-runner-<name>.environment.DOCKER_HOST = "unix:///run/podman/podman.sock";` because `forgejo-runner` checks various common socket locations on its own[^1].

Furthermore, `cfg.settings.container.docker_host`, which I proposed in https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3415228555, is for mounting a Docker (or Docker-compatible) socket into a container and _not_ the socket `forgejo-runner` uses to start containers.

If `DOCKER_HOST=unix:///run/podman/podman.sock` for compat is needed in CI job of type `host`, users can accomplish that by setting `cfg.settings.runner.envs.DOCKER_HOST = "unix:///run/podman/podman.sock";`.

[^1]: https://code.forgejo.org/forgejo/runner/src/tag/v12.13.1/internal/app/cmd/daemon.go#L224-L232
