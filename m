From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Thu, 23 Oct 2025 18:56:48 +0000
Message-ID: <454909.rc2456782039@nixpkgs.nixlore.dev>
In-Reply-To: <454909.patch.f433ce8df078@nixpkgs.nixlore.dev>
References: <454909@nixpkgs.nixlore.dev> <454909.patch.f433ce8df078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454909#discussion_r2456782039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -39,15 +39,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    yarn --offline compile
> +    yarn --offline build:types
>    '';
>  
>    # We do it in postPatch, since it needs to be fixed before buildPhase
>    postPatch = ''
> -    patchShebangs bin/fish-lsp
> +    if [ -e bin/fish-lsp ]; then

We should rather use a condition based on nix code to notice breakages in the future
