From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 19:02:03 +0000
Message-ID: <593134.rc4699542699@nixpkgs.nixlore.dev>
In-Reply-To: <593134.rc4699403012@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev> <593134.rc4699403012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#discussion_r4699542699
X-GitHub-Login: reckenrode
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

I switched it to `.diff`, but GNOME’s GitLab instance is down right now. I’ll push an update once I can get a new hash.
