From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/node/build-npm-package: enable structuredAttrs
Date: Wed, 07 Jan 2026 19:33:57 +0000
Message-ID: <471597.rc2669823229@nixpkgs.nixlore.dev>
In-Reply-To: <471597.patch.1483e84ee0dd@nixpkgs.nixlore.dev>
References: <471597@nixpkgs.nixlore.dev> <471597.patch.1483e84ee0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471597#discussion_r2669823229
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -6,6 +6,9 @@ npmConfigHook() {
>      # Use npm patches in the nodejs package
>      export NIX_NODEJS_BUILDNPMPACKAGE=1
>      export prefetchNpmDeps="@prefetchNpmDeps@"
> +    # Make npmDeps available as an environment variable to @prefetchNpmDeps@
> +    # when __structuredAttrs is enabled
> +    export npmDeps

I believe we should do any number of the following:
1. This should be moved right before the `@prefetchNpmDeps@ --map-cache` call below, because it essentially passing an argument there.
2. We should probably not depend on the environment variable `npmDeps` to begin with - and instead use something similar to the `CACHE_MAP_PATH` variable that is already used to provide "arguments" to the `--map-cache` case.
3. Probably better than using an environment variable would be to extend `fetch-npm-deps` to expect a positional argument after `--map-cache <content_path>` - and then never export `npmDeps`.
