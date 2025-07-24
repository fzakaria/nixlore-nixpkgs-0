From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tev: 1.29 -> 2.3.1
Date: Thu, 24 Jul 2025 12:19:36 +0000
Message-ID: <427809.rc2228358847@nixpkgs.nixlore.dev>
In-Reply-To: <427809.rc2228247584@nixpkgs.nixlore.dev>
References: <427809@nixpkgs.nixlore.dev> <427809.rc2228247584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427809#discussion_r2228358847
X-GitHub-Login: Tom94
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

Thank you, I did not realize. Had copied the libX11 dependency from the previous package.nix. Fixed.
