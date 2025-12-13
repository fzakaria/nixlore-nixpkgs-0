From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Sat, 13 Dec 2025 18:44:48 +0000
Message-ID: <470517.rc2616465295@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.ab89ffc4b119@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.ab89ffc4b119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2616465295
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
> @@ -272,6 +276,10 @@
>  
>          NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
>  
> +        # Cache version controls which features are enabled in prefetch-npm-deps
> +        # Version 2+ enables packument fetching for workspace support
> +        NPM_CACHE_VERSION = toString cacheVersion;

I would say, we could first review the code. Than gradually migrate a few packages for testing in a new pull request and if everything works, we can add starting migrating all of them + add a warning if derivations are lacking the version number.
