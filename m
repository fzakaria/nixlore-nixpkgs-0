From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 05 Apr 2026 16:54:03 +0000
Message-ID: <501051.rc3037091771@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.f59dea8718b1@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.f59dea8718b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3037091771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,133 @@
> [...]
> +      };
> +    };
> +
> +    services.nginx = mkIf (cfg.virtualHost != null) {
> +      enable = true;
> +      # https://github.com/FuzzyGrim/Yamtrack/blob/v0.25.0/nginx.conf
> +      virtualHosts.${cfg.virtualHost} = {
> +        serverName = lib.mkDefault "yamtrack.localhost";

```suggestion
```
the virtualhost should just match the servername
