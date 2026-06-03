From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman-game: build for Linux too, not just Darwin
Date: Wed, 03 Jun 2026 22:34:17 +0000
Message-ID: <527746.rc3352316026@nixpkgs.nixlore.dev>
In-Reply-To: <527746.patch.94bb01d2747b@nixpkgs.nixlore.dev>
References: <527746@nixpkgs.nixlore.dev> <527746.patch.94bb01d2747b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527746#discussion_r3352316026
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacman-game/package.nix b/pkgs/by-name/pa/pacman-game/package.nix
> @@ -15,6 +15,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  # The upstream Makefile hardcodes clang++, which is the default compiler on
> +  # Darwin but not on Linux. Use the stdenv compiler so it builds everywhere.
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-fail "clang++" "c++"
> +  '';
> +

```suggestion
  nativeBuildInputs = [ installShellFiles ] ;
```
