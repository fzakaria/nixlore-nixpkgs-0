From: "ndonfris" <ndonfris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Fri, 10 Oct 2025 05:55:22 +0000
Message-ID: <446470.rc2418572758@nixpkgs.nixlore.dev>
In-Reply-To: <446470.patch.2ff2f48c5a78@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev> <446470.patch.2ff2f48c5a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#discussion_r2418572758
X-GitHub-Login: ndonfris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -39,32 +39,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
> -      --add-flags "$out/share/fish-lsp/out/cli.js" \
> +      --add-flags "$out/share/fish-lsp/dist/fish-lsp" \
>        --prefix PATH : "${
>          lib.makeBinPath [
> -          fish
> +          fish # TODO: may be removable, seems to build and function fine without it

[![suggestion](https://img.shields.io/badge/suggestion-3B82F6)](https://pullpo.io/cc?l=suggestion) 
I don't think one of these should be removed without the other. For all features to work, the server expects both commands to be accessible in the `$PATH`.
