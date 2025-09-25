From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: Don't add python dependency by default
Date: Thu, 25 Sep 2025 09:46:50 +0000
Message-ID: <445799.rc2378473729@nixpkgs.nixlore.dev>
In-Reply-To: <445799.rc2376510786@nixpkgs.nixlore.dev>
References: <445799@nixpkgs.nixlore.dev> <445799.rc2376510786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445799#discussion_r2378473729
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

Installing `iproute2` would only install the binaries, installing `iproute2.scripts` would install the scripts.
