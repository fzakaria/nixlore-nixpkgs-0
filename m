From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: Don't add python dependency by default
Date: Wed, 24 Sep 2025 17:25:46 +0000
Message-ID: <445799.rc2376510786@nixpkgs.nixlore.dev>
In-Reply-To: <445799.patch.94a62b70da0d@nixpkgs.nixlore.dev>
References: <445799@nixpkgs.nixlore.dev> <445799.patch.94a62b70da0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445799#discussion_r2376510786
X-GitHub-Login: dotlambda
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

We could instead add `"scripts"` here and move routel to `$scripts/bin`.
See also https://pad.lassul.us/TBRO8uvAQGGDYy-YuxijWw#Removing-Bash-from-derivations.
