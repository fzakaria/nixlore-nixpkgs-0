From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Tue, 19 May 2026 16:36:20 +0000
Message-ID: <521733.rc3267957204@nixpkgs.nixlore.dev>
In-Reply-To: <521733.rc3267025339@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev> <521733.rc3267025339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#discussion_r3267957204
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -110,25 +111,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    install -m0644 Resources/{container-migration.plist,icon.icns} "$app_contents/Resources"
> +      substitute Info.plist "$app_contents/Info.plist" \
> +        --replace-fail ''\'''${EXECUTABLE_NAME}' wesnoth${suffix} \
> +        --replace-fail '$(PRODUCT_BUNDLE_IDENTIFIER)' org.wesnoth.Wesnoth${suffix} \
> +        --replace-fail ''\'''${PRODUCT_NAME}' "$app_name"
> +
> +      cp -r Resources/SDLMain.nib "$app_contents/Resources/"
> +      install -m0644 Resources/{container-migration.plist,icon.icns} "$app_contents/Resources"

It's at the very least unrelated to the pull request. We don't have a formatter for inline shell scripts but I'd prefer keeping it as is.
