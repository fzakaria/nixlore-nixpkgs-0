From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 23:01:04 +0000
Message-ID: <591060.rc4792778485@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792778485
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
> @@ -0,0 +1,194 @@
> [...]
> +    cp ${ghc-bootstrap-src}/common/test/GmpZero.hs t/GmpZero.hs
> +    (cd t && "$out/bin/ghc" -v0 -O --make GmpZero.hs -o gz && ./gz > gz.txt && printf "(2400000,0)\n" | diff - gz.txt)
> +    # System.Posix.Process links against libraries/unix/cbits
> +    printf 'import System.Posix.Process\nmain = forkProcess (return ()) >>= getProcessStatus True False >>= print\n' > t/Fork.hs
> +    (cd t && "$out/bin/ghc" -v0 -package unix --make Fork.hs -o fork && [ "$(./fork)" = "Just (Exited ExitSuccess)" ])
> +    # The compacting collector on every major collection (rts-compact-x86_64.patch)
> +    printf 'main = let xs = [1 .. 300000 :: Int] in print (length xs, sum xs)\n' > t/Compact.hs
> +    (cd t && "$out/bin/ghc" -v0 --make Compact.hs -o compact && [ "$(./compact +RTS -c -K64m -RTS)" = "(300000,45000150000)" ])

Some of these feel a little unnecessary. The test for the bootstrap compiler failing to compile is when it fails to compile the real compiler.
