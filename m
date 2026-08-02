From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove hallucinated npmDepsFetcherVersion 3
Date: Sun, 02 Aug 2026 05:08:15 +0000
Message-ID: <548225.rc3697921358@nixpkgs.nixlore.dev>
In-Reply-To: <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev> <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225#discussion_r3697921358
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
> @@ -301,7 +301,14 @@
>  
>            # Fetcher version controls which features are enabled in prefetch-npm-deps
>            # Version 2+ enables packument fetching for workspace support
> -          NPM_FETCHER_VERSION = toString fetcherVersion;
> +          NPM_FETCHER_VERSION =
> +            let
> +              # Increment when we introduce a new version.
> +              latestFetcherVersion = 2;

If you're gonna handle the "max" case, should probably also handle the "min" case too. E.g., I assume `-1` and `0` are also invalid. Is that handled elsewhere, or should it be part of this "is valid version" assertion?
