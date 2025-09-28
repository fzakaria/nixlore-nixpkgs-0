From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 19:14:17 +0000
Message-ID: <446307.rc2386281392@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386273096@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386273096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386281392
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -843,119 +817,144 @@ in
> [...]
> +                type = "L+";
> +                argument = lib.strings.normalizePath "${configFile}";
>                };
> -            }) localNotificationsMap
> -          );
> +            };
> +          }
> +        ;

I personally also prefer `systemd.tmpfiles.rules` but in the initial PR for the crowdsec module one of [nixpkgs maintainers was suggesting to use the `settings` variant](https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986124561). I don't know why though http://tornaxo7.de/emojis/peepoShrug.png
