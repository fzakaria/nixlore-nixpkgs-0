From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.pandoc: build with -f+embed_data_files
Date: Wed, 01 Apr 2026 20:29:45 +0000
Message-ID: <505790.c4172786817@nixpkgs.nixlore.dev>
In-Reply-To: <505790@nixpkgs.nixlore.dev>
References: <505790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505790#issuecomment-4172786817
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine at a glace. We probably can set `enableSeparateDataOutput = false` to avoid unused data in runtime dependencies.

Edit: Shouldn't it rather go into configuration-common.nix?

> pkgs/development/haskell-modules/configuration-nix.nix:
> ```
> # NIX-SPECIFIC OVERRIDES/PATCHES FOR HASKELL PACKAGES
> # [...]
> # In general, this file should *not* contain overrides that fix build failures that could
> # also occur on standard, FHS-compliant non-Nix systems. For example, if tests have a compile
> # error, that is a bug in the package, and that failure has nothing to do with Nix.
> #
> # Common examples which should *not* be a part of this file:
> # [...]
> # * enabling/disabling certain features in packages
> #
> # If you have an override of this kind, see configuration-common.nix instead.
> ```
