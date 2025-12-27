From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 27 Dec 2025 05:04:07 +0000
Message-ID: <472278.rc2648877732@nixpkgs.nixlore.dev>
In-Reply-To: <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev> <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#discussion_r2648877732
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +}:
> +
> +let
> +  # Pre-fetch the V8 binary that rusty_v8 wants to download
> +  rusty_v8_archive = fetchurl {
> +    url = "https://github.com/denoland/rusty_v8/releases/download/v142.2.0/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz";
> +    hash = "sha256-xHmofo8wTNg88/TuC2pX2OHDRYtHncoSvSBnTV65o+0=";
> +  };

This will fail on aarch64-linux and on non-linux platforms. There are multiple packages on nixpkgs that also depend on `rusty_v8`, and `deno` actually exports the archive so it can be used in packages (although most packages seem to copy the fetcher expression). Search for `fetchLibrustyV8` for examples.
