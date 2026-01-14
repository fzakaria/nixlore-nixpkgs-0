From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 14 Jan 2026 20:43:51 +0000
Message-ID: <470517.rc2691984482@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.08e805c5504e@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.08e805c5504e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2691984482
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -22,6 +23,160 @@ fn cache_map_path() -> Option<PathBuf> {
> [...]
> +/// Fetch and cache packuments (package metadata) for all packages.
> +///
> +/// This is needed because npm may query package metadata for optional peer dependencies
> +/// and for workspace packages.
> +///
> +/// npm's cache policy checks that the Accept header matches between the cached
> +/// request and the new request. npm can request packuments with two different headers:
> +/// 1. "corgiDoc" (abbreviated metadata) - used initially

Hilarious.
