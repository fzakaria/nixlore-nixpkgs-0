From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Tue, 10 Mar 2026 14:07:34 +0000
Message-ID: <495256.rc2912007751@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2912007751
X-GitHub-Login: onny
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

i prefer merging default settings values with lib.mkMerge and then just pass rsshub.settings to the environment https://github.com/NixOS/nixpkgs/blob/71caefce12ba78d84fe618cf61644dce01cf3a96/nixos/modules/services/web-apps/oncall.nix#L105
