From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Mon, 29 Sep 2025 13:58:06 +0000
Message-ID: <446981.rc2388094238@nixpkgs.nixlore.dev>
In-Reply-To: <446981.rc2387886590@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev> <446981.rc2387886590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#discussion_r2388094238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -48,6 +54,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.optional (cfg.openFirewall) cfg.port;

```suggestion
    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
```
Otherwise we always define an empty list which creates noise when debugging the defined options.
