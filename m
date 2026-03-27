From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 13:35:05 +0000
Message-ID: <495256.rc3001043406@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc3001028117@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc3001028117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3001043406
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,122 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +      requires = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +
> +      environment = {
> +        # Manage logs in systemd.
> +        NO_LOGFILES = "1";
> +        PORT = "1200";

It has been moved into default value of settings.
