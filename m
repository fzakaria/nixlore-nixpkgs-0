From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:36 +0000
Message-ID: <491344.rc4178714407@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3523269115@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3523269115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178714407
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      $out/share/icons/hicolor/256x256/apps/vortex.png
> +
> +    # Wrap with electron
> +    makeWrapper ${electron}/bin/electron $out/bin/vortex \
> +      --add-flags $out/opt/vortex \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --set GTK_USE_PORTAL 0 \
> +      --set IGNORE_UPDATES yes

#487711 is still open. The package currently uses explicit wrappers; adopting the shared hook can follow once it lands.

AI-assisted: OpenCode (Sol-6.1).
