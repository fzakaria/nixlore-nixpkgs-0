From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 18:48:57 +0000
Message-ID: <593134.rc4699403012@nixpkgs.nixlore.dev>
In-Reply-To: <593134.patch.0f5b950f199a@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev> <593134.patch.0f5b950f199a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#discussion_r4699403012
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
> @@ -43,6 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    # Fix incompatible pointer type error with Clang 22 when building CoreText support.
> +    # Upstream MR: https://gitlab.gnome.org/GNOME/pango/-/merge_requests/947
> +    ./coretext-fix-incompatible-pointer-type-error-with-clang.patch
> +    # Fix build failure with Clang 23.
> +    (fetchpatch2 {

Shouldn't we use either `fetchpatch` or `.diff` ([TIL](https://github.com/NixOS/nixpkgs/issues/257446#issuecomment-2240976194), thanks 👀) here?

See also the warning in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/e614a50dee6674833f3f6b0842be7672d595d0c6/pkgs/README.md#fetching-patches).
