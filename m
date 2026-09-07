From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: support autologin
Date: Mon, 07 Sep 2026 13:49:37 +0000
Message-ID: <560780.rc3950323333@nixpkgs.nixlore.dev>
In-Reply-To: <560780.patch.477a86df848b@nixpkgs.nixlore.dev>
References: <560780@nixpkgs.nixlore.dev> <560780.patch.477a86df848b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560780#discussion_r3950323333
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -25,6 +26,41 @@ let
> [...]
> +        set -euo pipefail
> +
> +        session="${sessionData.autologinSession}"
> +        desktops="${sessionData.desktops}"
> +
> +        for sessionFile in \
> +          "$desktops/share/wayland-sessions/$session.desktop" \
> +          "$desktops/share/xsessions/$session.desktop"

noctalia-greeter is wayland-only, so can remove the for loop entirely
```suggestion
```
