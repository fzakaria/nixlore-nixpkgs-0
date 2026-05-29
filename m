From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Fri, 29 May 2026 22:29:56 +0000
Message-ID: <525524.rc3327209352@nixpkgs.nixlore.dev>
In-Reply-To: <525524.patch.5c67f42faa52@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev> <525524.patch.5c67f42faa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#discussion_r3327209352
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zilla-slab/package.nix b/pkgs/by-name/zi/zilla-slab/package.nix
> @@ -14,14 +15,9 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ installFonts ];
>  
> -    mkdir -p $out/share/fonts/truetype
> -    cp -v zilla-slab/ttf/*.ttf $out/share/fonts/truetype/
> -
> -    runHook postInstall
> -  '';
> +  dontInstallWebfonts = true;

any particular reason to not install webfonts? I don't see anything wrong with them. (the hope is that webfonts will always be installed when applicable, so if you use `dontInstallWebfonts` it would be nice to leave a note explaining why not)

I don't even think we have an in-tree use of the flag rn, it just simply hasn't come up in practice.
