From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: auto-set defaults for URL scheme handlers
Date: Fri, 27 Feb 2026 18:23:15 +0000
Message-ID: <494847.rc2865612513@nixpkgs.nixlore.dev>
In-Reply-To: <494847.patch.b2a0f6df5775@nixpkgs.nixlore.dev>
References: <494847@nixpkgs.nixlore.dev> <494847.patch.b2a0f6df5775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494847#discussion_r2865612513
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -138,6 +138,33 @@ in
> [...]
> +          # and user-level configuration (~/.config/mimeapps.list).
> +          if [ -f $out/share/applications/mimeinfo.cache ]; then
> +              scheme_handler_defaults=""
> +              while IFS='=' read -r mime apps; do
> +                  handler_count=$(printf '%s' "$apps" | tr ';' '\n' | grep -c . || true)
> +                  if [ "$handler_count" -eq 1 ]; then
> +                      handler=$(printf '%s' "$apps" | sed 's/;*$//')
> +                      scheme_handler_defaults="''${scheme_handler_defaults}$mime=$handler

What's happening here with the end quote on the next line, at column 0?
