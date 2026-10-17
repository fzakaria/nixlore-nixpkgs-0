From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: replace timezone hack with even worse timezone hack
Date: Sat, 17 Oct 2026 13:22:24 +0000
Message-ID: <575187.rc4302797845@nixpkgs.nixlore.dev>
In-Reply-To: <575187.patch.90a5ab5b86e3@nixpkgs.nixlore.dev>
References: <575187@nixpkgs.nixlore.dev> <575187.patch.90a5ab5b86e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575187#discussion_r4302797845
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -109,14 +109,9 @@ let
> [...]
> -          # See also: https://github.com/flathub/com.valvesoftware.Steam/blob/28481f09f33c12b6ac7421d13af9ed1523c54ec4/steam_wrapper/steam_wrapper.py#L160
> -          if [ -z ''${TZ+x} ]; then
> -            new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
> -            if [ $? -eq 0 ]; then
> -              export TZ="$new_TZ"
> -            fi
> -          fi
> +          # Redirect /etc/localtime to our faked location in /usr/share to make p-v happy

```suggestion
          # Redirect /etc/localtime to our faked location in /usr/share to make pressure-vessel happy
```
