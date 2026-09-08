From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: support autologin
Date: Tue, 08 Sep 2026 02:51:55 +0000
Message-ID: <560780.rc3953903651@nixpkgs.nixlore.dev>
In-Reply-To: <560780.rc3950414231@nixpkgs.nixlore.dev>
References: <560780@nixpkgs.nixlore.dev> <560780.rc3950414231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560780#discussion_r3953903651
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -25,6 +26,41 @@ let
> [...]
> +          "$desktops/share/wayland-sessions/$session.desktop" \
> +          "$desktops/share/xsessions/$session.desktop"
> +        do
> +          if [ -f "$sessionFile" ]; then
> +            command="$(grep -m1 '^Exec=' "$sessionFile" | cut -d= -f2- || true)"
> +
> +            if [ -n "$command" ]; then
> +              printf '%s\n' "$command" > "$out"

I've prepended the environment variables to the command. I'm not sure how much of an issue this is in practice, since I think the WMs / DEs set those environment variables themselves anyway.
