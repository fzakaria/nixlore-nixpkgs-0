From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove hallucinated npmDepsFetcherVersion 3
Date: Sun, 02 Aug 2026 10:31:23 +0000
Message-ID: <548225.rc3698706521@nixpkgs.nixlore.dev>
In-Reply-To: <548225.rc3697490155@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev> <548225.rc3697490155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225#discussion_r3698706521
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
> @@ -301,7 +301,14 @@
> [...]
>            # Version 2+ enables packument fetching for workspace support
> -          NPM_FETCHER_VERSION = toString fetcherVersion;
> +          NPM_FETCHER_VERSION =
> +            let
> +              # Increment when we introduce a new version.
> +              latestFetcherVersion = 2;
> +            in
> +            lib.throwIf (fetcherVersion > latestFetcherVersion)

good question, is assert preferred over lib.throwIf?
