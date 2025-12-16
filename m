From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Tue, 16 Dec 2025 11:32:53 +0000
Message-ID: <471172.rc2622908802@nixpkgs.nixlore.dev>
In-Reply-To: <471172.rc2621138798@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.rc2621138798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2622908802
X-GitHub-Login: ShamrockLee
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

How am I supposed to pass additional flags? I could use
> 
> ```diff
> -curlOpts="$curlOpts --header @./private-token"
> +curl+=(--header @./private-token)
> ```
> 
> but the comment says
> 
> > `netrcPhase` should not [...] access [...] the `${curl[@]}` array
> 
> What shall I do?

Append/prepend `curlOpts` as before, or append/prepend `curlOptsList` which is now a Bash array.

I add the note because, `netrcPhase` now has access to the `"${curl[@]}"` implementation detail, and I'm afraid that people would abuse it.

> This breaks https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgitlab/default.nix#L97

That's worrisome. It shouldn't if implemented correctly.

Have you confirmed that it breaks?
