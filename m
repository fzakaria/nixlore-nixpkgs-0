From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tev: 1.29 -> 2.3.1
Date: Thu, 24 Jul 2025 11:29:17 +0000
Message-ID: <427809.rc2228247584@nixpkgs.nixlore.dev>
In-Reply-To: <427809@nixpkgs.nixlore.dev>
References: <427809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427809#discussion_r2228247584
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,82 +1,100 @@
> [...]
> -      libXext
> -    ]);
> +    ++ lib.optionals stdenv.isLinux [
> +      libX11
> +      xorg.libXrandr
> +      xorg.libXinerama
> +      xorg.libXcursor
> +      xorg.libXi

This bit is inconsistent: either prefix libX11 with `xorg` too (it's there too) or remove it whatsoever and add those libraries to the args at the top (X11 libraries are exposed to top level inside `callPackage`)
