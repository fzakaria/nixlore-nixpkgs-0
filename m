From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Mon, 05 Oct 2026 15:08:16 +0000
Message-ID: <553221.rc4185530666@nixpkgs.nixlore.dev>
In-Reply-To: <553221.patch.b7d735da625c@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev> <553221.patch.b7d735da625c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#discussion_r4185530666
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

This will run into E2BIG if the amount of directories is too big. Chunk the array and make a loop of batched realpath.
