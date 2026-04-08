From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Wed, 08 Apr 2026 11:48:40 +0000
Message-ID: <504814.rc3051103814@nixpkgs.nixlore.dev>
In-Reply-To: <504814.patch.5d7966d3d48c@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev> <504814.patch.5d7966d3d48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#discussion_r3051103814
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -5,183 +5,176 @@
> [...]
> +
> +    # executable wrapper
> +    makeWrapper '${lib.getExe electron}' "$out/bin/element-desktop" \
> +      --add-flags "$out/share/element/app.asar" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --add-flags ${lib.escapeShellArg commandLineArgs}
> +  ''
> +  # --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher.so \

This is still required in the wrapper, for `seshat-node` to work correctly.
