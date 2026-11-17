From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 17 Nov 2026 12:02:37 +0000
Message-ID: <571580.rc4599274710@nixpkgs.nixlore.dev>
In-Reply-To: <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4599274710
X-GitHub-Login: me-and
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

I'm almost always in favour of adding tests, but I'm not sure about this one. It seems like it's testing the implementation rather than the desired behaviour, and I struggle to imagine scenarios where it might fail for reasons other than a deliberate change in the implementation.

This isn't "please remove", to be clear – I'm particularly open to disagreement and discussion on this point – just my initial reaction to this test is that it doesn't add much value relative to the maintenance burden.
