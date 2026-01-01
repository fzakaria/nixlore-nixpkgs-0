From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Thu, 01 Jan 2026 18:40:27 +0000
Message-ID: <470517.rc2656543522@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.ab89ffc4b119@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.ab89ffc4b119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2656543522
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
> @@ -215,6 +215,10 @@
>        # A string with a JSON attrset specifying registry mirrors, for example
>        #   {"registry.example.org": "my-mirror.local/registry.example.org"}
>        npmRegistryOverridesString ? config.npmRegistryOverridesString,
> +      # Cache format version. Bump this to invalidate all existing hashes.
> +      # Version 1: original format (tarballs only)
> +      # Version 2: includes packuments for workspace support
> +      cacheVersion ? 1,

The pnpm tooling uses `fetcherVersion` for the same use case. Perhaps it should be the same here?
