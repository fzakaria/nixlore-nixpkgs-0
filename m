From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callPackage: preserve functionArgs
Date: Wed, 17 Sep 2025 17:54:35 +0000
Message-ID: <443442.rc2356304434@nixpkgs.nixlore.dev>
In-Reply-To: <443442.rc2355165824@nixpkgs.nixlore.dev>
References: <443442@nixpkgs.nixlore.dev> <443442.rc2355165824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443442#discussion_r2356304434
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -107,29 +107,35 @@ let
>        # is that nix has no way to "passthrough" args while preserving the reflection
>        # info that callPackage uses to determine the arguments).

Not really, the commit is about adding `overrideScope` so that it can modify the arguments passed to the package function and will be correctly re-created even after calling `.override { }` on a given package. (Note that before implementing this, `callPackageWith` was used: https://github.com/nixos/nixpkgs/commit/731e0fa7423ae34cf25bf967c90228ec7ea99e10).

That being said, it is true that `make-package-set.nix` contains various reimplementations of functionality also found elsewhere in Nixpkgs. These are sometimes buggy or have surprising behavior (https://github.com/NixOS/nixpkgs/issues/26561). I think that because it is so old, it likely predates a lot of the generic functionality now found in `lib.customization`. I think `haskellPackages` could probably be ported to `makeScopeWithSplicing` and I have been planning to do this at some point™ for a long time, but never got around to it. I am somewhat fearful that such a change would require breaking existing behavior, though.
