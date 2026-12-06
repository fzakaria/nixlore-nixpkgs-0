From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: Add the ability to cross-compile a stage3 bindist
Date: Sun, 06 Dec 2026 18:40:36 +0000
Message-ID: <597366.rc4818206152@nixpkgs.nixlore.dev>
In-Reply-To: <597366.rc4818150334@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev> <597366.rc4818150334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366#discussion_r4818206152
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -389,6 +393,10 @@ assert stdenv.buildPlatform == stdenv.hostPlatform || stdenv.hostPlatform == std
>  assert lib.assertMsg (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
>    "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
>  
> +assert
> +  enableStage3
> +  -> lib.versionAtLeast version "10.1.20261114" && stdenv.hostPlatform != stdenv.targetPlatform;
> +

The assertion there (`stdenv.buildPlatform.canExecute stdenv.hostPlatform`) is still accurate, because GHC requires the build machine to be able to execute the _output_ of the stage1 tools when `hostPlatform == targetPlatform`. And GHC still requires `buildPlatform == hostPlatform`: https://gitlab.haskell.org/ghc/ghc/-/blob/8067c2f9b77435a6572c01c306ba3ead867c63e5/configure.ac#L363-376.

So it would be possible to hook a stage3 build up to not-`buildPackages`, but would require lots of shuffling around the platforms to build GHC _as if_ it was `buildPackages`.

Doing that would be useful, but it's probably still valuable to have an output that's the unconfigured stage3 bindist. Because if you run the bindist `./configure` like `installPhase`, then it will point to the `pkgsCross` C toolchain closure. But for use as a bootstrap compiler, ideally `./configure` would run on the target machine, so it would use the target's native C toolchain. It's still possible to decouple the configured/installed stage3 from the `pkgsCross` toolchain, but it requires patching more paths.
