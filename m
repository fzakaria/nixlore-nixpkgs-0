From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: avoid filenames with an @ in them
Date: Mon, 13 Oct 2025 17:01:17 +0000
Message-ID: <450122.rc2426873623@nixpkgs.nixlore.dev>
In-Reply-To: <450122.patch.232410970a26@nixpkgs.nixlore.dev>
References: <450122@nixpkgs.nixlore.dev> <450122.patch.232410970a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450122#discussion_r2426873623
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
> @@ -12,11 +12,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>      mkdir -p $out/{etc,lib,share}/calamares
>      cp -r modules $out/lib/calamares/
>      cp -r config/* $out/etc/calamares/
>      cp -r branding $out/share/calamares/
>  
> +    # Nixpkgs doesn't like having files with `@` symbols in them.
> +    mv $out/share/calamares/branding/nixos/notesqml{-,@}unfree.qml

Is it really Nixpkgs that doesn't like having the `@` or Nix?

Shouldn't nix just rename the store path appropriately?

Would we consider this a Nix bug?

Maybe there is already an upstream issue about it that we could link here. If not - do we feel strongly enough about this to create one?
