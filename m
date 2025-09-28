From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 19:29:43 +0000
Message-ID: <446307.rc2386293964@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386271286@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386271286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386293964
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -843,119 +817,144 @@ in
> [...]
> +                  localParsersS00RawDir
> +                  localParsersS01ParseDir
> +                  localParsersS02EnrichDir
> +                  localContextsDir
> +                  notificationsDir
> +                  pluginDir
> +                ]
> +            )

`lib.removePrefix "/var/lib/" dataDir` would work but it's definitely clunky
