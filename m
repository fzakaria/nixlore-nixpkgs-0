From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove hallucinated npmDepsFetcherVersion 3
Date: Sun, 02 Aug 2026 02:52:03 +0000
Message-ID: <548225.rc3697490155@nixpkgs.nixlore.dev>
In-Reply-To: <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev> <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225#discussion_r3697490155
X-GitHub-Login: dotlambda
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

Just out of curiosity, why not `assert` or `assertMsg`?
