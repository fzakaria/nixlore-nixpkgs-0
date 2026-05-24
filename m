From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:52:18 +0000
Message-ID: <509610.rc3295216280@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295216280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +              builtins.map (
> +                s: if lib.strings.hasPrefix "/" s then "unix://${s}" else s
> +              ) config.virtualisation.docker.listenOptions
> +            else
> +              [ ]
> +          )
> +          ++ (lib.optional config.virtualisation.podman.enable "unix:///run/podman/podman.sock")
> +        );

```suggestion
        docker.hosts = lib.mkDefault (
          lib.optionals config.virtualisation.docker.enable
            (builtins.map (
              s: if lib.strings.hasPrefix "/" s then "unix://${s}" else s
            ) config.virtualisation.docker.listenOptions)
          ++ lib.optional config.virtualisation.podman.enable "unix:///run/podman/podman.sock"
        );
```
