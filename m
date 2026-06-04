From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pigz: adopt and touch up
Date: Thu, 04 Jun 2026 23:11:21 +0000
Message-ID: <528109.rc3359408525@nixpkgs.nixlore.dev>
In-Reply-To: <528109.patch.2f469e5b317a@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev> <528109.patch.2f469e5b317a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109#discussion_r3359408525
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
> @@ -17,31 +19,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      install -Dm755 pigz "$out/bin/pigz"
>      ln -s pigz "$out/bin/unpigz"
> -    install -Dm755 pigz.1 "$out/share/man/man1/pigz.1"
> -    ln -s pigz.1 "$out/share/man/man1/unpigz.1"
> -    install -Dm755 pigz.pdf "$out/share/doc/pigz/pigz.pdf"
> +    install -Dm755 pigz.1 "$man/share/man/man1/pigz.1"
> +    ln -s pigz.1 "$man/share/man/man1/unpigz.1"
> +    install -Dm755 pigz.pdf "$doc/share/doc/pigz/pigz.pdf"

fwiw I think you can probably just `installMan` from `installShellFiles`
