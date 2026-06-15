From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 15 Jun 2026 13:55:40 +0000
Message-ID: <529621.rc3414002735@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3414002735
X-GitHub-Login: NyCodeGHG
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

If a machine has both docker and podman enabled, this currently defaults to podman.
What if the user wants the runner to use docker instead?
Do we call this an unsupported configuration or do we want to provide an option to change the container runtime?
