From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove hallucinated npmDepsFetcherVersion 3
Date: Sun, 02 Aug 2026 15:14:08 +0000
Message-ID: <548225.rc3699476877@nixpkgs.nixlore.dev>
In-Reply-To: <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev> <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225#discussion_r3699476877
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
> @@ -300,8 +300,19 @@
> [...]
> +                1 # Initial version
> +                2 # enables packument fetching for workspace support
> +              ];
> +            in
> +            assert lib.assertMsg (lib.elem fetcherVersion validFetcherVersions)
> +              "fetchNpmDeps: fetcher version must be one of: ${
> +                lib.concatMapStringsSep ", " toString validFetcherVersions
> +              }.";

Maybe
```suggestion
            assert
              lib.elem fetcherVersion validFetcherVersions
              || throw "fetchNpmDeps: fetcher version must be one of: ${
                lib.concatMapStringsSep ", " toString validFetcherVersions
              }.";
```
is the best option: https://github.com/NixOS/nixpkgs/issues/523851
But this is not really performance critical, so it doesn't matter.
