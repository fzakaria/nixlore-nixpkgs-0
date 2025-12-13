From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setserial: undrop, adopt and fix build
Date: Sat, 13 Dec 2025 16:11:12 +0000
Message-ID: <469970.rc2616389942@nixpkgs.nixlore.dev>
In-Reply-To: <469970.rc2615958547@nixpkgs.nixlore.dev>
References: <469970@nixpkgs.nixlore.dev> <469970.rc2615958547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469970#discussion_r2616389942
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postConfigure = ''
> +    substituteInPlace Makefile \
> +      --replace-fail /usr/man/ /share/man/ \
> +      --replace-fail DESTDIR out
> +  '';
> +
> +  preInstall = ''mkdir -p "$out/bin" "$out/share/man/man8"'';

I avoided that patch because alpine PKGBUILDS don't have any explicit license attached to them also I'd prefer to carry our own trivial patches vs depending on external projects/infrastructure.
