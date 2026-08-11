From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 11 Aug 2026 05:30:06 +0000
Message-ID: <524420.rc3755450104@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3755450104
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,318 @@
> [...]
> +    CACHE_DRIVER = "redis";
> +    QUEUE_DRIVER = "redis";
> +    SESSION_DRIVER = "redis";
> +
> +    MAIL_DRIVER = "log";
> +  }
> +  // optionalAttrs cfg.enableTraefik {
> +    TRUSTED_PROXIES = "*";

```suggestion
    TRUSTED_PROXIES = "127.0.0.1";
```

This shouldn't be set to accept all proxies by default.
