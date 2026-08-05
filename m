From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kener,nixos/kener: init at 4.1.2, init module
Date: Wed, 05 Aug 2026 12:57:27 +0000
Message-ID: <549506.rc3720725865@nixpkgs.nixlore.dev>
In-Reply-To: <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev> <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506#discussion_r3720725865
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kener.nix b/nixos/modules/services/monitoring/kener.nix
> @@ -0,0 +1,138 @@
> [...]
> +          defaultText = lib.literalExpression "config.services.redis.servers.kener.unixSocket";
> +          description = "The host that redis will listen on.";
> +        };
> +        port = lib.mkOption {
> +          type = lib.types.port;
> +          default = 0;
> +          description = "The port that redis will listen on. Set to zero to disable TCP.";
> +        };

I think unifying this into a `createLocally` pattern would be better, always using the unix socket should be preferred imo.

Look up createLocally on https://search.nixos.org for examples
