From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Sat, 03 Jan 2026 06:36:09 +0000
Message-ID: <470517.rc2658759530@nixpkgs.nixlore.dev>
In-Reply-To: <470517.rc2658555001@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.rc2658555001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2658759530
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -28,6 +28,29 @@ npmConfigHook() {
> [...]
> +      local -r cacheVersion=$(cat "$npmDeps/cache_version")
> +    else
> +      local -r cacheVersion="1"
> +    fi
> +
> +    # Only run this in buildNpmPackage, this is just for a nicer error message; we trust that
> +    # people using the setup hook directly also know how FODs work. ;)
> +    if [[ -n ${NIX_NPM_CACHE_VERSION+x} ]] && [[ $NIX_NPM_CACHE_VERSION != $cacheVersion ]]; then

There is no functional difference between the two versions but i find mine more readable because of prefix operators.
