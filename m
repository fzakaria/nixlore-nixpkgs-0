From: "Sandesh282" <Sandesh282@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Sat, 30 May 2026 11:08:04 +0000
Message-ID: <525524.rc3328598201@nixpkgs.nixlore.dev>
In-Reply-To: <525524.rc3327209352@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev> <525524.rc3327209352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#discussion_r3328598201
X-GitHub-Login: Sandesh282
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

Switched to `outputs = ["out" "webfont"]` for the packages that have woff/woff2 files.. these are zilla-slab, ostrich-sans, and drafting-mono. The sources do ship web fonts so it makes sense to install them.
