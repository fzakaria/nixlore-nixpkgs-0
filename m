From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Mon, 25 May 2026 22:08:11 +0000
Message-ID: <507097.rc3300117955@nixpkgs.nixlore.dev>
In-Reply-To: <507097.rc3070227453@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.rc3070227453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r3300117955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
> @@ -0,0 +1,164 @@
> [...]
> +      Restart = "on-failure";
> +    };
> +
> +    environment.CONTAINER_HOST = cfg.podmanSocket;
> +
> +    path = [ config.virtualisation.podman.package.helpersBin ];
> +
> +    after = lib.optional config.virtualisation.podman.enable "podman.service";

Probably does not matter to much, but we should use at least lib.mkIf

```suggestion
    after = lib.mkIf config.virtualisation.podman.enable "podman.service";
```
