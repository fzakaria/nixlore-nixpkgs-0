From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Wed, 15 Apr 2026 16:00:41 +0000
Message-ID: <506793.rc3087771195@nixpkgs.nixlore.dev>
In-Reply-To: <506793.rc3036227820@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.rc3036227820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3087771195
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -607,9 +605,17 @@ let
> [...]
> +                    [ buildPlatformConfigureFlag ]
> +                  else if p == "host" && elem p configurePlatforms then
> +                    [ hostPlatformConfigureFlag ]
> +                  else if p == "target" && elem p configurePlatforms then
> +                    [ targetPlatformConfigureFlag ]
> +                  else
> +                    [ ]
> +                ) [ "build" "host" "target" ]

We routinely rebuild everything. Rebuilding once, when we'd do it anyway >> less maintainable code forever.
