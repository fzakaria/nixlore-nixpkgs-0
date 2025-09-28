From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:53:24 +0000
Message-ID: <446307.rc2386271286@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386271286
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

"Previous message" for context: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3344097991

From https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=:
> These options take a whitespace-separated list of directory names. The specified directory names must be relative, and may not include "..". If set, when the unit is started, **one or more directories by the specified names will be created (including their parents) below the locations defined in the following table.**

Wait a minute. Doesn't that mean that we can put this code into `StateDirectory` and `ConfigurationDirectory`?
