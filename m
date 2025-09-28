From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:56:15 +0000
Message-ID: <446307.rc2386273096@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386273096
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

There's also this huge part which is bothering me a bit because it's very repetitive.
It's mostly just creating links to files which, I think, can be moved into a function which we just need to call.
But I'd like to do that _after_ everything else has been done (and works, lol).
