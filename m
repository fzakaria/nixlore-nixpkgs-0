From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 05:48:08 +0000
Message-ID: <470517.rc2654847716@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.ab89ffc4b119@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.ab89ffc4b119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2654847716
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -78,7 +101,11 @@ npmConfigHook() {
>  
>      local cachePath
>  
> -    if [ -z "${makeCacheWritable-}" ]; then
> +    # When a given cache key has multiple entries (which is the case with
> +    # cache version 2), npm always needs to write to the cache.

Do you remember whether you ran into this when creating this PR? This looks like it's always been the behavior of cacache, and is not related to the recent Node 24 bump.
