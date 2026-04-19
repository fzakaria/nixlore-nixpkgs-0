From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 16:03:41 +0000
Message-ID: <511229.rc3107104764@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106702045@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106702045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3107104764
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2266,6 +2281,318 @@ builtins.intersectAttrs super {
>      in
>      super.iserv-proxy.overrideScope (_: overlay);
> 
> +  # When a build fails with one of
> +  #   * Haskell pre-processor: could not execute: <tool>
> +  #   * <tool>: createProcess: posix_spawnp: does not exist
> +  # it's because the library lacks 'build-tool-depends: <tool>'.
> +  # Note cabal2nix hides this for a few tools, e.g.

Haskell dependencies need to be propagated and hspec `build-depends` on `hspec-discover`. (I guess cabal2nix doesn't move, but duplicate the dependency since you can potentially use the hspec-discover library.)
