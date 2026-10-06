From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Tue, 06 Oct 2026 14:21:50 +0000
Message-ID: <570661.rc4196450952@nixpkgs.nixlore.dev>
In-Reply-To: <570661.rc4190014901@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.rc4190014901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4196450952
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

is this one of the place we can use the options syntax like I did in [homebox](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/homebox.nix#L87)

--

I'm thinking like 
```
{option}`${opts.package.withPlugins} {option}`${opts.withPlugins}
```
