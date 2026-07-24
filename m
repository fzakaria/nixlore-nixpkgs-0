From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: auto-set defaults for URL scheme handlers
Date: Fri, 24 Jul 2026 22:59:03 +0000
Message-ID: <494847.rc3648616324@nixpkgs.nixlore.dev>
In-Reply-To: <494847.patch.b2a0f6df5775@nixpkgs.nixlore.dev>
References: <494847@nixpkgs.nixlore.dev> <494847.patch.b2a0f6df5775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494847#discussion_r3648616324
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -138,6 +138,32 @@ in
> [...]
> +                      handler=$(printf '%s' "$apps" | sed 's/;*$//')
> +                      scheme_handler_defaults="''${scheme_handler_defaults}$mime=$handler"$'\n'
> +                  fi
> +              done < <(grep '^x-scheme-handler/' $out/share/applications/mimeinfo.cache || true)
> +              if [ -n "$scheme_handler_defaults" ]; then
> +                  printf '[Default Applications]\n%s' "$scheme_handler_defaults" > $out/share/applications/mimeapps.list
> +              fi
> +          fi

I fear that bash might not be the most readable way to do this. Can I suggest moving this to a small helper script in the language of your choice to make this more legible (python is probably the most appropriate choice)?
