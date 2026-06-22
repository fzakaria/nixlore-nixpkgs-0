From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 22 Jun 2026 06:44:35 +0000
Message-ID: <531744.rc3450256570@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3450256570
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -34,6 +34,19 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ makeBinaryWrapper ];
>  
>    postPatch = ''
> +    ${lib.optionalString (with stdenv.buildPlatform; isAarch64 && isLinux) /* sh */ ''
> +      # st_mode offset in struct stat differs by architecture on Linux glibc:

todo: there should be an upstream issue or PR for this (if not, please open one).

If there's an issue, the comment can be replaced with a link to the issue.
If there's a PR, the `postPatch` can be replaced with a `patches` attribute that pulls in the patch via `fetchpatch`.
