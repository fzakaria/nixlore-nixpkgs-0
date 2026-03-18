From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvz-portable{,-unwrapped}: init at 0.1.19
Date: Wed, 18 Mar 2026 22:05:11 +0000
Message-ID: <491173.rc2956496308@nixpkgs.nixlore.dev>
In-Reply-To: <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
References: <491173@nixpkgs.nixlore.dev> <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491173#discussion_r2956496308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    install -Dm644 $src/LICENSE $out/share/licenses/pvz-portable/LICENSE
> +    install -Dm644 $src/COPYING $out/share/licenses/pvz-portable/COPYING
> +
> +    install -Dm664 $src/archlinux/io.github.wszqkzqk.pvz-portable.desktop $out/share/applications/io.github.wszqkzqk.pvz-portable.desktop
> +    install -Dm644 $src/icon.png $out/share/icons/hicolor/512x512/apps/io.github.wszqkzqk.pvz-portable.png
> +    for size in 16 32 48 64 128 256; do
> +      mkdir -p $out/share/icons/hicolor/''${size}x$size/apps
> +      magick $src/icon.png -resize ''${size}x$size $out/share/icons/hicolor/''${size}x$size/apps/io.github.wszqkzqk.pvz-portable.png

We want to take the files relative to our current working directory as otherwise future patches or the ones from overrides never apply and that silently.
