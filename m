From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Thu, 23 Oct 2025 19:35:26 +0000
Message-ID: <446470.rc2456959625@nixpkgs.nixlore.dev>
In-Reply-To: <446470.rc2418572758@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev> <446470.rc2418572758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#discussion_r2456959625
X-GitHub-Login: llakala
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

Well, it would already be in $PATH from `nativeBuildInputs`. I'll keep it around for now, though.
