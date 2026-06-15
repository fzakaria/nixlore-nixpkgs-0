From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 10:59:04 +0000
Message-ID: <531744.rc3412921338@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3412245391@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3412245391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3412921338
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  # The raw binary @ $bin will need wrapping to get the stdlib @ $lib, but this
> +  # allows more flexiblity to build one’s own wrapper with a different stdlib.
> +  # In the future, this could be extended with mirthPackages.
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin" "$bin/bin" "$lib/lib/mirth" "$doc/share/doc/mirth" \

I did some spots but not all did I know off-hand how to use `install` for
