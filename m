From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 11 Mar 2026 02:03:30 +0000
Message-ID: <495256.rc2915434679@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2912007751@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2912007751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2915434679
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +      description = "RSSHub - Everything is RSSible";
> +      wantedBy = [ "multi-user.target" ];
> +      after = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +      requires = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +
> +      environment = {
> +        # Manage logs in systemd.
> +        NO_LOGFILES = "1";

For complex configurations, `mkMerge` is great. In fact, I use `mkMerge` in my own configuration as well. But in nixos module, specially here, it is simple enough to merge settings directly.
