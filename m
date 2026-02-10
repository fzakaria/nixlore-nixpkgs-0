From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Tue, 10 Feb 2026 17:32:26 +0000
Message-ID: <480680.rc2789320250@nixpkgs.nixlore.dev>
In-Reply-To: <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2789320250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -59,19 +139,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  # tauri installs the jre without preserving symlinks
> +  # so we just symlink it again into the install location
> +  # on darwin, we also create a wrapper for the binary inside the app bundle
> +  postInstall = lib.optionalString isDesktopVariant ''
> +    res_dir="$out/lib/Stirling-PDF/"
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''

We could use an if else here to not overwrite the variable
