From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Wed, 01 Jul 2026 18:42:03 +0000
Message-ID: <529621.rc3508303910@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3414002735@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3414002735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3508303910
X-GitHub-Login: ratsclub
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

I agree with the idea that setting `cfg.settings.container.docker_host` would take precedence over everything else. This allows people to control what they want to use.

As _another_ suggestion, what about `containerRuntime` as an option? 

```nix
containerRuntime = mkOption {
  type = types.nullOr (types.enum [ "docker" "podman" ]);
  default = null;
};
```

The user would be able to select `docker` or `podman` explicitly, and the module do whatever is needed for each runtime: assertions, groups, setting `cfg.settings.container.docker_host` if one of the options is chosen.

- `docker_host` is set: takes precedence over everything else
- `containerRuntime != null`: assertions, groups, sets `docker_host`...
