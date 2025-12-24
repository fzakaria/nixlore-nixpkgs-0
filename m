From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 01:20:13 +0000
Message-ID: <453904.rc2644550396@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2644550396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,266 @@
> [...]
> +      # whether to enable automatic invalidation of the fetcher fod (fixed output derivation)
> +      # use together with `fodNameGenerator` and `argNamesForFodInvalidation`
> +      # by default all derivation args in `argNamesForFodInvalidation` are used to create a hash,
> +      # which becomes part of the name of the fetcher fod, if any of those args change, the fod gets a new name and is invalidated
> +      #
> +      # we do this to make sure that we become aware of bugs in the fetcher immediately,
> +      # e.g. after breaking changes in deno upstream force source changes to the fetcher,
> +      # and not after years, when the fods slowly get removed from the nix cache

```suggestion
      # and not after years, when the sources may no longer be available
```
that is not true
