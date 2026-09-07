From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: support autologin
Date: Mon, 07 Sep 2026 18:49:05 +0000
Message-ID: <560780.rc3952057731@nixpkgs.nixlore.dev>
In-Reply-To: <560780.rc3950323333@nixpkgs.nixlore.dev>
References: <560780@nixpkgs.nixlore.dev> <560780.rc3950323333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560780#discussion_r3952057731
X-GitHub-Login: dtomvan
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

Noctalia may launch x11 sessions though? It might not make that much sense to use noctalia with some x11 environment, but greetd can launch x11 sessions so why wouldn't noctalia be able to do that?
