From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Mon, 05 Oct 2026 23:43:06 +0000
Message-ID: <570661.rc4190014901@nixpkgs.nixlore.dev>
In-Reply-To: <570661.patch.a119e652a4fd@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.patch.a119e652a4fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4190014901
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -33,40 +34,55 @@ let
> [...]
> -          inherit (cfg) plugins;
> -        };
> +        default = cfg.package.withPlugins cfg.withPlugins;
>          defaultText = literalExpression ''
> -          config.services.navidrome.package.override {
> -            inherit (config.services.navidrome) plugins;
> -          }
> +          config.services.navidrome.package.withPlugins config.services.navidrome.withPlugins;

Wow that's confusing, I had to read it like 3x. I believe it's right but made my head spin.
