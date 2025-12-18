From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 21:30:18 +0000
Message-ID: <471851.rc2632705334@nixpkgs.nixlore.dev>
In-Reply-To: <471851.rc2630940440@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.rc2630940440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2632705334
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -142,18 +142,20 @@ for url in "${urls[@]}"; do
> [...]
> +unset urlsResolved
>  
>  # Restore globbing settings
>  set +o noglob
>  
>  if test -n "$showURLs"; then
> -    echo "$urls" > $out
> +    echo "$urls[*]" > $out

I tried, but the old behaviour specifically specify the `stdenv.mkDerivation`-`name` as `urls` no matter what `name` is passed to the fetcher., and `tests.invalidateFetcherByDrvHash` explicitly relies on passing an alternative `name` to the fetcher.

What makes the problem more complex is `fetchurl`'s `name` argument being considered the "default name" to fall back to when `pname` and `version` are not presented for the convenience of derived fetchers.

The one-off solution would be reimplementing the tester to use `overrideAttrs`. (To minimize the impact, we could do it only when the `name` argument change doesn't change the FOD's `drvPath`.) Another is to change how the `fetchurl` passes `name` when `showURL` is set as `true`.
