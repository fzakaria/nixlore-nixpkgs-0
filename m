From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 09:41:28 +0000
Message-ID: <435345.rc2290498369@nixpkgs.nixlore.dev>
In-Reply-To: <435345.rc2289936178@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.rc2289936178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2290498369
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -0,0 +1,18 @@
> +{
> +  gccgo,
> +  fetchurl,
> +  buildPackages,
> +}:
> +
> +let
> +  version = "1.17.13";

> Go <= 1.4: a C toolchain.
> 1.5 <= Go <= 1.19: a Go 1.4 compiler.

https://go.dev/doc/install/source#go14

Yes, one route to build go 1.17 is to leverage a go 1.4 compiler, which being written in C can be built with most any C toolchain.
But the other route is to use the gccgo frontend for GCC

>  The GCC 5 releases include a complete implementation of the Go 1.4 user libraries. The Go 1.4 runtime is not fully merged, but that should not be visible to Go programs.
> ...
>  The GCC 8 releases include a complete implementation of the Go 1.10.1 release. The Go 1.10 runtime has now been fully merged into the GCC development sources, and concurrent garbage collection is fully supported.
> ...
> The GCC 12 and 13 releases include a complete implementation of the Go 1.18 standard library. However, GCC does not yet include support for generics.

https://go.dev/doc/install/gccgo#Releases

So here `gccgo` is currently referring to `GCC` 14.

This does make the bootstrap graph:

every prior step up to `gcc14` -> `go_1_17` -> `go_1_20` -> `go_1_22` -> `go_1_25`

We could do:

every prior step up to `gccN` (since we need a c toolchain for 1.4 and prior) -> `go_1_4` -> `go_1_17` -> `go_1_20` -> `go_1_22` -> `go_1_25`
But if `gccN` is already capable of building `go_1_17` we might just skip `go_1_14`.

---

There was a message in the zulip about trying this bootstrap with `1.4` in the matrix so we'll see

Edit: actually I just saw the update to the PR that `1.4` won't work for modern darwin
