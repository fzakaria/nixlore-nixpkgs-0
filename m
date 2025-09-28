From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 19:23:25 +0000
Message-ID: <446307.rc2386289826@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386271286@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386271286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386289826
X-GitHub-Login: TornaxO7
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

Hm... on the other hand I don't really see a nice way on how to include that. https://tornaxo7.de/emojis/monkaHmm.png

Let's take [`dataDir`](https://github.com/NixOS/nixpkgs/blob/038fe94da3714114890806153dbf35ebaa88ce55/nixos/modules/services/security/crowdsec.nix#L11) for example. It's later used (with its absolute path) for the [config file of crowdsec](https://github.com/NixOS/nixpkgs/blob/038fe94da3714114890806153dbf35ebaa88ce55/nixos/modules/services/security/crowdsec.nix#L607)

So on the one hand, we need some absolute paths for the crowdsec config for example but on the other hand we need just the directory name or relative path for the [`StateDirectory=` and `ConfigurationDirectory=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) option. https://tornaxo7.de/emojis/thonk.png
