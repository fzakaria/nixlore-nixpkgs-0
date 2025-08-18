From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: jailbreak and patch tests
Date: Mon, 18 Aug 2025 10:09:27 +0000
Message-ID: <432513.rc2281946266@nixpkgs.nixlore.dev>
In-Reply-To: <432513.patch.2bfc888eaaee@nixpkgs.nixlore.dev>
References: <432513@nixpkgs.nixlore.dev> <432513.patch.2bfc888eaaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432513#discussion_r2281946266
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -83,6 +83,16 @@ in
> [...]
> +  ghc-typelits-natnormalise = warnAfterVersion "0.7.11" (
> +    appendPatch (pkgs.fetchpatch {
> +      name = "ghc-typelits-natnormalise-0.7.11-test-fix.patch";
> +      url = "https://github.com/clash-lang/ghc-typelits-natnormalise/commit/a133c7e4dc38834e0cd913eeb7a10d501642dc26.patch";
> +      sha256 = "sha256-HqGLrbIcLJ8DP0Qe1jU4p4Tt8bykOd7qqskdNwXVcPs=";
> +      includes = [ "tests/ErrorTests.hs" ];
> +    }) (doJailbreak super.ghc-typelits-natnormalise_0_7_11)
> +  );

The combination of `super.ghc-typelits-natnormalise_0_7_11` and `warnAfterVersion "0.7.11"` won't do much, but it also doesn't hurt I guess.

The commit message doesn't reflect the latest changes, yet, I think.
