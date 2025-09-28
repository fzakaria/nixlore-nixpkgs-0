From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 19:09:09 +0000
Message-ID: <446307.rc2386278309@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386273096@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386273096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386278309
X-GitHub-Login: SebastianStork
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

It might make sense to just use the upstream rule format (`systemd.tmpfiles.rules`). That would make it less descriptive but I think tmpfiles are complicated enough that this doesn't help much for readability anyway
