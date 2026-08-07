From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quarto: 1.9.37 -> 1.10.18, add aarch64-linux and aarch64-darwin support
Date: Fri, 07 Aug 2026 14:59:39 +0000
Message-ID: <549623.rc3736669937@nixpkgs.nixlore.dev>
In-Reply-To: <549623.patch.1c2e0a3960de@nixpkgs.nixlore.dev>
References: <549623@nixpkgs.nixlore.dev> <549623.patch.1c2e0a3960de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549623#discussion_r3736669937
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -134,9 +144,20 @@ stdenv.mkDerivation (finalAttrs: {
>      mv bin/* $out/bin
>      mv share/* $out/share
>  
> +    # upstream ships the page as share/man/quarto-man.man, where man(1) never
> +    # looks; the roff source needs no conversion
> +    mkdir -p $out/share/man/man1
> +    mv $out/share/man/quarto-man.man $out/share/man/man1/quarto.1

Can you use [`installManPage`](https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installmanpage)?
