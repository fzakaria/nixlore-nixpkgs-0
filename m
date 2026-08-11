From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 11 Aug 2026 23:05:23 +0000
Message-ID: <520557.rc3762365741@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.b10318756379@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.b10318756379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3762365741
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    install -Dm444 ./assets/cardwire-gui.desktop \
> +      $out/share/applications/cardwire-gui.desktop
> +
> +    for icon in ./assets/icons/*.svg; do
> +      install -Dm444 "$icon" "$out/share/icons/hicolor/scalable/apps/$(basename "$icon")"
> +    done
> +
> +    installShellCompletion --cmd cardwire \

Consider gating this behind whether the `buildPlatform` is equal to the `hostPlatform`
