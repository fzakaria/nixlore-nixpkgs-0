From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 07 Oct 2025 06:24:41 +0000
Message-ID: <445672.rc2409521372@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2409521372
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -802,8 +877,19 @@ lib.fix (
>          runHook postCheck
>        '';
>  
> +      # stdenv.make-derivation sets `doCheck = false` when the build platform can't directly execute the host platform
> +      # which means the `checkPhase` ends up disabled and we need to sneak it back in somehow
> +      # TODO: avoid this workaround - add some sort of doCheckEmulated?

Adding this to stdenv.make-derviation would rebuild the world no?
