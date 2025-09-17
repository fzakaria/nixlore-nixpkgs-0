From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callPackage: preserve functionArgs
Date: Wed, 17 Sep 2025 11:13:58 +0000
Message-ID: <443442.rc2355165824@nixpkgs.nixlore.dev>
In-Reply-To: <443442.patch.1a14dc6e44ee@nixpkgs.nixlore.dev>
References: <443442@nixpkgs.nixlore.dev> <443442.patch.1a14dc6e44ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443442#discussion_r2355165824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -107,29 +107,35 @@ let
>        # is that nix has no way to "passthrough" args while preserving the reflection
>        # info that callPackage uses to determine the arguments).

This comment... reads very much like the thing that we're fixing here. Does that mean that the premise of "we can't use `callPackage`" might be wrong with a change like this (either here or elsewhere)?

(this is a rather vague idea, I have not really looked into `make-package-set.nix` in depth, yet, but I have painfully noticed that we're rolling our own while I was working/experimenting on `lib.customisation.callPackageWith` - I would really like to find a way to reduce the rolling-our-own-factor here)
