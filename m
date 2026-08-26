From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Wed, 26 Aug 2026 12:48:39 +0000
Message-ID: <550046.rc3862852447@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3853353067@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3853353067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3862852447
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,584 @@
> [...]
> +      !isDatabaseUnixSocket && cfg.database.port != null
> +    ) ":${toString cfg.database.port}"
> +  }/${lib.strings.escapeURL cfg.database.name}";
> +
> +  redisEnv =
> +    if isRedisUnixSocket then
> +      {
> +        REDIS_URL = "unix://${config.services.redis.servers.greenlight.unixSocket}";

good point, thanks
