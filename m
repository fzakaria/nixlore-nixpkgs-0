From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 14:36:44 +0000
Message-ID: <495256.rc3001378785@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc3001359505@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc3001359505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3001378785
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,137 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    services.redis.servers.rsshub = lib.mkIf (cfg.redis.enable && cfg.redis.createLocally) {
> +      enable = true;
> +      port = cfg.redis.port;
> +    };
> +
> +    services.rsshub.settings = lib.mkIf cfg.redis.enable {
> +      CACHE_TYPE = "redis";

No. Like misskey and other modules, redis should be enable by user explicitly to avoid implicait conflictions.

chromium is too huge. It must be selected by user instead of packing by default.
