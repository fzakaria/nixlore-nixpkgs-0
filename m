From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Fri, 29 May 2026 11:26:08 +0000
Message-ID: <525524.rc3323996326@nixpkgs.nixlore.dev>
In-Reply-To: <525524.patch.a1ccf58e341b@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev> <525524.patch.a1ccf58e341b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#discussion_r3323996326
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drafting-mono/package.nix b/pkgs/by-name/dr/drafting-mono/package.nix
> @@ -14,11 +16,12 @@ stdenvNoCC.mkDerivation {
> [...]
> +  nativeBuildInputs = [ installFonts ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/share/fonts/truetype
> -    cp fonts/*/*.otf $out/share/fonts/truetype
> +    installFonts fonts/*/*.otf

Don't need the `installFonts` command here; that's already done automatically by the hook, same with the other ones. You can also just remove the empty `installPhase` after those are removed.

```suggestion
```
