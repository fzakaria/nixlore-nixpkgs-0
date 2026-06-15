From: "dcdq" <dcdq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 15 Jun 2026 18:07:07 +0000
Message-ID: <529621.rc3415557041@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3414002735@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3414002735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3415557041
X-GitHub-Login: dcdq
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

I wish I could remember exactly. The things contributing to the issue were the infix booleans potentially in combination with the docker/podman issue identified here. It was annoying, I was experimenting with the runner in kubernetes and trying nix-snapshotter and similar approaches, beats me its been a while but i had to patch or fork the gitea-actions-runner module to get past it. If it's possible without much trouble to let users set these flags manually, it can only help I think.
