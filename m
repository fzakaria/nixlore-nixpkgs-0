From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gzdoom,uzdoom,zmusic: change dynamic linking to static
Date: Sun, 06 Sep 2026 23:02:56 +0000
Message-ID: <560575.rc3945538242@nixpkgs.nixlore.dev>
In-Reply-To: <560575.patch.5137704e3b14@nixpkgs.nixlore.dev>
References: <560575@nixpkgs.nixlore.dev> <560575.patch.5137704e3b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560575#discussion_r3945538242
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
> @@ -76,10 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
>    # Apple dropped GL support
>    # Shader's loading will throw an error while linking
>    cmakeFlags = [
> -    "-DDYN_GTK=OFF"
> -    "-DDYN_OPENAL=OFF"
> +    (lib.cmakeBool "DYN_GTK" false)
> +    (lib.cmakeBool "DYN_OPENAL" false)

This should be done in a separate commit.
