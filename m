From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: running cross tests
Date: Sat, 25 Oct 2025 12:22:07 +0000
Message-ID: <451928.rc2462749049@nixpkgs.nixlore.dev>
In-Reply-To: <451928.patch.900bd5968fd0@nixpkgs.nixlore.dev>
References: <451928@nixpkgs.nixlore.dev> <451928.patch.900bd5968fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451928#discussion_r2462749049
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,75 @@
> [...]
> +      lib.versionAtLeast ghc.version "9.6" && stdenv.hostPlatform.emulatorAvailable buildPackages;
> +
> +    # Many suites use Template Haskell for test discovery, including QuickCheck
> +    canCheck = hasBuiltinTH || canProxyTH;
> +
> +    # stdenv.make-derivation sets `doCheck = false` when the build platform can't directly execute the host platform
> +    # which means the `checkPhase` ends up disabled for cross and we need to sneak it back in somehow
> +    # TODO: avoid this workaround - add some sort of doCheckEmulated?

This is pretty hacky, but I don't see another way to run tests by default unless we change `make-derivation` itself.
We could settle for `passthru.tests` though
