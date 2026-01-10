From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fleet: init module
Date: Sat, 10 Jan 2026 22:08:39 +0000
Message-ID: <478440.rc2679020926@nixpkgs.nixlore.dev>
In-Reply-To: <478440.patch.981a4a76d5bd@nixpkgs.nixlore.dev>
References: <478440@nixpkgs.nixlore.dev> <478440.patch.981a4a76d5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478440#discussion_r2679020926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fleet.nix b/nixos/modules/services/misc/fleet.nix
> @@ -0,0 +1,239 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      group = "${cfg.group}";
> +      extraGroups = lib.optionals cfg.createRedisLocally [ "redis-fleet" ];

```suggestion
      extraGroups = lib.mkIf cfg.createRedisLocally [ config.services.redis.servers.fleet.group ];
```
