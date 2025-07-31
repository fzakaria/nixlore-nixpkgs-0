From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix build for musl
Date: Thu, 31 Jul 2025 11:19:58 +0000
Message-ID: <429585.rc2245099758@nixpkgs.nixlore.dev>
In-Reply-To: <429585.rc2244407997@nixpkgs.nixlore.dev>
References: <429585@nixpkgs.nixlore.dev> <429585.rc2244407997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429585#discussion_r2245099758
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      name = "musl.patch";
> +      url = "https://lore.kernel.org/linux-ext4/20250722194053.GO2672022@frogsfrogsfrogs/raw";
> +      hash = "sha256-8I5bBZB9VA8wHXYJc8f9xSVBs1cTzj+5+4fVY/Ojvxw=";
> +    })

I've renamed it to "portability.patch", as you're right it's not musl-specific.  This is still more meaningful to a Nixpkgs contributor than "0018-fuse2fs-fix-logging-redirection", which doesn't make it clear at all why Nixpkgs would be including this patch in particular.
