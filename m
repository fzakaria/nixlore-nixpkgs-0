From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: add optional wrapping with filter utils; add optional `gnugrep` replacement symlinks
Date: Tue, 21 Oct 2025 17:55:58 +0000
Message-ID: <443087.rc2449223004@nixpkgs.nixlore.dev>
In-Reply-To: <443087.patch.faf2de06835a@nixpkgs.nixlore.dev>
References: <443087@nixpkgs.nixlore.dev> <443087.patch.faf2de06835a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443087#discussion_r2449223004
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugrep/package.nix b/pkgs/by-name/ug/ugrep/package.nix
> @@ -40,28 +62,68 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  postFixup = ''
> -    for i in ug+ ugrep+; do
> -      wrapProgram "$out/bin/$i" --prefix PATH : "$out/bin"
> -    done
> -  '';
> +  postFixup =
> +    with lib;

The use of `with lib;` in a large scope is not recommended, see https://nix.dev/guides/best-practices#with-scopes.
