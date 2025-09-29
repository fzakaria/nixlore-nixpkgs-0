From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 29 Sep 2025 13:29:48 +0000
Message-ID: <446307.rc2387973483@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386273096@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386273096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2387973483
X-GitHub-Login: SuperSandro2000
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

`systemd.tmpfiles.rules` does not allow changing any existing entry. You can only ever append things to it and because of that it is soft deprecated.
