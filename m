From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sat, 17 Oct 2026 22:12:38 +0000
Message-ID: <572622.rc4304724865@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4304439627@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4304439627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4304724865
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ installFonts ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # ArtCraft build uses CRAFT_FONTS_DIR with upstream's fonts/ tree (not fontconfig paths).
> +    cp -r fonts $out/fonts

Yes, I checked the hook’s source `pkgs/by-name/in/installFonts/install-fonts.sh`. It hardcodes destination paths like `$out/share/fonts/truetype`, `$out/share/fonts/opentype`, there’s no way to make it output to an arbitrary directory.

The ArtCraft apps need `CRAFT_FONTS_DIR` to point at upstream’s original fonts/ tree layout (not split into truetype/opentype/... subfolders), so the hook’s output structure doesn’t match what’s needed here. Using it would mean either reorganizing the files again afterwards (defeating the point of using the hook) or changing how the consuming apps resolve `CRAFT_FONTS_DIR`, which isn’t something we control from this package.

I’ll drop installFonts from nativeBuildInputs since it isn’t used (and would actually duplicate files into `$out/share/fonts/` otherwise).

PS : (crrect me if I said an error)
