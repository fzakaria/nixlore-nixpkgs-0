From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Thu, 12 Nov 2026 00:22:54 +0000
Message-ID: <583440.rc4544733805@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4544733805
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,230 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.redis.createLocally -> cfg.settings.REDIS_HOST == "localhost";
> +        message = "services.ghostfolio.settings.REDIS_HOST must be localhost when services.ghostfolio.redis.createLocally is enabled";

```suggestion
        message = ''
        	services.ghostfolio.settings.REDIS_HOST must be localhost when 			
        	services.ghostfolio.redis.createLocally is enabled
        '';
```

And also, `127.0.0.1` is a valid local redis address too, but this assertion rejects it. Maybe we should just drop the assertion.
