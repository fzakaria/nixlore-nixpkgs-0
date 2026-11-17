From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 17 Nov 2026 11:57:09 +0000
Message-ID: <571580.rc4599221228@nixpkgs.nixlore.dev>
In-Reply-To: <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4599221228
X-GitHub-Login: me-and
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

Not blocking: I'd much prefer any non-trivial Nix code to be outside a string interpolation block. I find it much harder to understand the logic otherwise. This case isn't too bad, but I'd still rather avoid multi-line Nix expressions within string interpolation.

```suggestion
          ''
          + (if osxkeychainSupport then
              ''
                [ "$(git var GIT_CONFIG_SYSTEM)" = ${finalAttrs.finalPackage}/etc/gitconfig ]
                cfg="git config --system --no-includes"
                [ "$($cfg --get-all credential.helper)" = osxkeychain ]
                [ "$($cfg --get-all include.path)" = /etc/gitconfig ]
                # the include comes after the defaults, so /etc/gitconfig wins
                [ "$($cfg --name-only --list | tail -n1)" = include.path ]
              ''
            else
              ''
                [ "$(git var GIT_CONFIG_SYSTEM)" = /etc/gitconfig ]
              ''
          )
          + ''
```
