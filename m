From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: support autologin
Date: Mon, 07 Sep 2026 14:00:22 +0000
Message-ID: <560780.rc3950414231@nixpkgs.nixlore.dev>
In-Reply-To: <560780.patch.477a86df848b@nixpkgs.nixlore.dev>
References: <560780@nixpkgs.nixlore.dev> <560780.patch.477a86df848b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560780#discussion_r3950414231
X-GitHub-Login: samiser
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

logging in through the greeter sets `XDG_SESSION_TYPE`/`XDG_CURRENT_DESKTOP`/`XDG_SESSION_DESKTOP` [from the desktop entry](https://github.com/noctalia-dev/noctalia-greeter/blob/eebac5bf6488ac038c5582a89fb369dc146849d9/src/greeter/greeter_sessions.cpp#L228-L244) but this autologin would bypass that. you should be able to do it by grepping `DesktopNames=` and prefixing the command with `env ...`
