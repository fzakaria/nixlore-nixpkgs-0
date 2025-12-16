From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Tue, 16 Dec 2025 12:34:22 +0000
Message-ID: <471172.rc2623108176@nixpkgs.nixlore.dev>
In-Reply-To: <471172.rc2621138798@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.rc2621138798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2623108176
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

> Have you confirmed that it breaks?

yes, I tried your PR (as is), but `--header @./private-token` from  fetchgitlab is not propagated, because curlOpts and curlOptsList are already processed by the time netrcPhase is run.

You can try this yourself:
* Comment out the [check for credential env vars](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgitlab/default.nix#L72)
* `echo ">>>>> ${curl[@]}"` the curl opts in [builder.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L37) before `tryDownload`
* Run:
```
$ nix -L build --impure  --expr  'with (import ./. {}); fetchFromGitLab { domain="example.invalid"; private=true; owner="hello"; repo="world"; rev="1.0.0"; }'
source> structuredAttrs is enabled
source> Running phase: netrcPhase
source> >>>>> curl --location --max-redirs 20 --retry 3 --retry-all-errors --continue-at - --disable-epsv --cookie-jar cookies --user-agent curl/8.17.0 Nixpkgs/26.05 --netrc-file /build/netrc
```

`--netrc-file` is there (because you set it in builder.sh), but `--header @./private-token` is not.
I can only "fix" it by directly extending the `curl` array, since that is the only thing that gets evaluated in builder.sh (curlOpts and curlOptsList are already processed).
