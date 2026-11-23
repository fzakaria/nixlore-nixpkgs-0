From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 23 Nov 2026 19:29:17 +0000
Message-ID: <571580.rc4670885455@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4599274710@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4599274710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4670885455
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -638,6 +647,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                ''
> +              else
> +                ''
> +                  [ "$(git var GIT_CONFIG_SYSTEM)" = /etc/gitconfig ]
> +                ''
> +            }
> +            touch $out
> +          '';

I srank the scope of the test to only check for the `/etc` files since that is the core bug worth making sure it doesn't regress
