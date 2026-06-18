From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Thu, 18 Jun 2026 01:20:13 +0000
Message-ID: <532664.rc3432418535@nixpkgs.nixlore.dev>
In-Reply-To: <532664.rc3429279476@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.rc3429279476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3432418535
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
> @@ -48,10 +50,18 @@ buildGoModule (finalAttrs: {
> [...]
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libgbm
> +          playwright-driver.browsers
> +        ]
> +      }
> +  ''

I gave it a shot while attempting to address the other review comments but ran into issues around playwright and paths it manages
