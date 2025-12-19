From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Fri, 19 Dec 2025 14:39:25 +0000
Message-ID: <471851.rc2635304988@nixpkgs.nixlore.dev>
In-Reply-To: <471851.rc2630940440@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.rc2630940440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2635304988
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

Addressed and added `tests.fetchurl.showURLs-urls-mirrors` by improving `testers.invalidateFetcherByDrvHash`.
