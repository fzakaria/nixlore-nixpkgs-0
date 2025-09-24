From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: Don't add python dependency by default
Date: Wed, 24 Sep 2025 19:44:35 +0000
Message-ID: <445799.rc2376878871@nixpkgs.nixlore.dev>
In-Reply-To: <445799.rc2376510786@nixpkgs.nixlore.dev>
References: <445799@nixpkgs.nixlore.dev> <445799.rc2376510786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445799#discussion_r2376878871
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -52,6 +53,12 @@ stdenv.mkDerivation rec {
> [...]
> +  + lib.optionalString (!withRoutel) ''
> +    # this would work via "SCRIPTS=" as makeflag but that would drop *all*
> +    # scripts if someone adds scripts in the future.
> +    substituteInPlace ip/Makefile --replace-fail "SCRIPTS=routel" "SCRIPTS="
> +    rm man/man8/routel.8
>    '';
>  
>    outputs = [

"Move libraries to a separate output. Often derivations depend only on the libraries and not on the binaries. Creating a separate lib output allows the dependent to pull in only the lib without the shell scripts in bin."

I do understand it this way that if i only need libs from a package, i wouldnt need the scripts. but most use cases for the `iproute2` package are its executable binaries. how do i install only the binaries and not the script in `"scripts"` if the package was split like this?
