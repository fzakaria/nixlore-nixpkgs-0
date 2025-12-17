From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Wed, 17 Dec 2025 23:02:05 +0000
Message-ID: <471172.rc2628920097@nixpkgs.nixlore.dev>
In-Reply-To: <471172.rc2621138798@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.rc2621138798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2628920097
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -26,13 +33,20 @@ fi
> [...]
>  if [ -n "$downloadToTemp" ]; then downloadedFile="$TMPDIR/file"; fi
>  
> +# NOTE:
> +# `netrcPhase` should not attempt to access builder.sh implementation details (e.g., the `${curl[@]}` array),
> +# The implementation detail could change in any Nixpkgs revision, including backports.
> +if [[ -n "${netrcPhase-}" ]]; then
> +    runPhase netrcPhase
> +    curl+=(--netrc-file "$PWD/netrc")

That fixes it for me. Thanks!
