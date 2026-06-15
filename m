From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 15 Jun 2026 17:08:56 +0000
Message-ID: <529621.rc3415228555@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3414002735@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3414002735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3415228555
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

Hm.. this is inherited from `nixos/gitea-actions-runner` which I worked on together with hexa 3 years ago.

Until now, I falsely assumed `virtualisation.docker.enable` conflicts with `virtualisation.podman.enable`. But no, it's `virtualisation.docker.enable` and `virtualisation.podman.dockerSocket.enable` (or `virtualisation.podman.dockerCompat`) which makes a lot more sense, honestly.

https://github.com/NixOS/nixpkgs/blob/e711415100c53bb79af9decac2a8df18946f234d/nixos/modules/virtualisation/podman/default.nix#L331-L342

https://code.forgejo.org/forgejo/runner/src/tag/v12.11.1/internal/pkg/config/config.example.yaml#L203-L209 did not exist back then.

Meaning there is little reason to keep setting `systemd.services.<name>.environment.DOCKER_HOST = "unix:///run/podman/podman.sock"`.

How about we set `cfg.settings.container.docker_host = lib.mkDefault "unix:///run/podman/podman.sock"` if Podman is enabled? We can emit a warning if both Docker and Podman are enabled and the user did not explicitly specify `cfg.settings.container.docker_host`.
