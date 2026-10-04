From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:38 +0000
Message-ID: <491344.rc4178714533@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3523269995@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3523269995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178714533
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    # Desktop icon
> +    install -Dm644 assets/images/vortex.png \
> +      $out/share/icons/hicolor/256x256/apps/vortex.png
> +
> +    # Wrap with electron
> +    makeWrapper ${electron}/bin/electron $out/bin/vortex \
> +      --add-flags $out/opt/vortex \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \

Both [wrappers now use `--add-flag`](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L296-L319), preserving each argument separately. The NXM forwarding regression passes on hosted CI.

AI-assisted: OpenCode (Sol-6.1).
