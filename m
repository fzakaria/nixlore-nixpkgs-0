From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Mon, 15 Dec 2025 23:05:49 +0000
Message-ID: <471172.rc2621138798@nixpkgs.nixlore.dev>
In-Reply-To: <471172.patch.04419e1b9620@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.patch.04419e1b9620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2621138798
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

This breaks https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgitlab/default.nix#L97
How am I supposed to pass additional flags? I could use

```diff
-curlOpts="$curlOpts --header @./private-token"
+curl+=(--header @./private-token)
```

but the comment says
> `netrcPhase` should not [...] access [...] the `${curl[@]}` array

What shall I do?
