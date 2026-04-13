From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 13 Apr 2026 20:17:46 +0000
Message-ID: <502388.rc3075570836@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3075570836
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,346 @@
> [...]
> +    "err" = 3;
> +    "warning" = 4;
> +    "notice" = 5;
> +    "info" = 6;
> +    "debug" = 7;
> +  };
> +  logLevel = lib.getAttr cfg.logLevel logLevelMappings;
> +in

```suggestion
  # use correct iptables for otbr-firewall (legacy vs nf-compat)
  iptables = let inherit (config.networking) firewall; in 
    if firewall.backend == "iptables" then firewall.package else pkgs.iptables;

in
```
