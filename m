From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Fri, 22 May 2026 21:19:59 +0000
Message-ID: <517630.rc3291265880@nixpkgs.nixlore.dev>
In-Reply-To: <517630@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3291265880
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/qhs-0.4.1-test-executable-path.patch b/pkgs/development/haskell-modules/patches/qhs-0.4.1-test-executable-path.patch
> @@ -0,0 +1,23 @@
> [...]
> +@@ -38,0 +42,7 @@ qhsSpec =
> ++
> ++qhsPathEnv :: IO [(String, String)]
> ++qhsPathEnv = do
> ++  env' <- getEnvironment
> ++  let qhsBinDir = "../../dist/build/qhs"
> ++      path = maybe qhsBinDir ((qhsBinDir ++ ":") ++) (lookup "PATH" env')
> ++  return $ ("PATH", path) : filter ((/= "PATH") . fst) env'

I looked into the remainder of the patch a bit more. I think this is the same thing as for example with `cabal-add`:

https://github.com/NixOS/nixpkgs/blob/f08b9889908600d73b77f9a364b15ab9b04a35c4/pkgs/development/haskell-modules/configuration-nix.nix#L63-L69

I.e. it should be possible to solve it easily that way, too - no patch to maintain required. If that's the case, this `export PATH=...` piece should be in `configuration-nix`, because it's nix-specific and we're not expecting it to go away with a new version of the package. Just the jailbreak would be in configuration-common, because we'd expect it to away eventually.
