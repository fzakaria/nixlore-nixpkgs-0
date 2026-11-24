From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 24 Nov 2026 12:17:03 +0000
Message-ID: <571580.rc4679852564@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4599274710@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4599274710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4679852564
X-GitHub-Login: SuperSandro2000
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

Yes, this is not a very good test. We want to set some option in /etc/gitconfig and verify if that is being read. We don't really care about the details how that is loaded, but it should be loaded.
