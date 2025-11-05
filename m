From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 13:00:29 +0000
Message-ID: <458083.rc2494378266@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494378266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -37,7 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./fix-include.patch
> -    ./fix-audiounit-makefile.patch
> +    # https://github.com/helge17/tuxguitar/pull/937
> +    (fetchpatch {
> +      url = "https://github.com/helge17/tuxguitar/pull/937/commits/6d4df91518ee46340fa473b80eb5d4638d282fae.patch";

Also, if upstream merges this while we wait for the PR, it'd be be better to use the merge commit hash.
