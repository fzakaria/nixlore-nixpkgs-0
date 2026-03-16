From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Mon, 16 Mar 2026 05:05:13 +0000
Message-ID: <495256.rc2938166254@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2938166254
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,141 @@
> [...]
> +      requires = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +
> +      environment = {
> +        # Manage logs in systemd.
> +        NO_LOGFILES = "1";
> +        PORT = toString cfg.port;
> +        # Disable listen any address by default.
> +        LISTEN_INADDR_ANY = "0";

Nitpicking here, but we could use something similar to [upstream](https://github.com/DIYgod/RSSHub/blob/bb98fff26941c6efcca635c7d9f836e5cc9b0819/flake.nix#L215-L217)
```nix
optionalAttrs (cfg.listenAddress == "0.0.0.0") {
  LISTEN_INADDR_ANY = "1";
};
```
Also, I noticed that listenAddress is missing now, and I think it would be helpful to add the option.
