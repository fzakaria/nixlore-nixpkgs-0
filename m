From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 15:34:00 +0000
Message-ID: <511229.rc3107063019@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106702045@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106702045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3107063019
X-GitHub-Login: alexfmpe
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

Clarifying, `cabal2nix` only hoists `hspec-discover` from `build-tools` to `build-tool-depends`, which is only related to (a)? What causes (b)?
