From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 23 Nov 2026 19:28:26 +0000
Message-ID: <571580.rc4670874923@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4599221228@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4599221228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4670874923
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -638,6 +647,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                  # the include comes after the defaults, so /etc/gitconfig wins
> +                  [ "$($cfg --name-only --list | tail -n1)" = include.path ]
> +                ''
> +              else
> +                ''
> +                  [ "$(git var GIT_CONFIG_SYSTEM)" = /etc/gitconfig ]
> +                ''
> +            }

changed it to be a block, hopefully thats easier to read
