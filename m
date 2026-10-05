From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Mon, 05 Oct 2026 16:26:42 +0000
Message-ID: <553221.rc4186300638@nixpkgs.nixlore.dev>
In-Reply-To: <553221.rc4185530666@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev> <553221.rc4185530666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#discussion_r4186300638
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -201,47 +201,68 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
>      # It's important to add the rpath in the order of -L..., so
>      # the link time chosen objects will be those of runtime linking.
>      declare -A rpaths
> +    declare -A processed
> +
> +    # Canonicalize all of the library directories.
> +    if [[ ${#libDirs[@]} -gt 0 ]]; then
> +        mapfile -t canonicalDirs < <(realpath -s -- "${libDirs[@]}")

The problem is that we create a lot of duplication in these arrays and it's easy to find 8x or 32x the same path in these arrays and then with some complicated monorepos with a large amount of object files, you can easily get there I'd say. It's not absolutely theoretical due to eager dupes.

I'm fine with leaving the batching aside and revisit once E2BIG is hit by someone (and after we do the deduplications), perhaps leave a note to tell the limits about this code to others?
