From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Tue, 19 May 2026 06:54:03 +0000
Message-ID: <517630.rc3264249622@nixpkgs.nixlore.dev>
In-Reply-To: <517630.rc3207305764@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev> <517630.rc3207305764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3264249622
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -129,6 +129,10 @@ in
>      assert super.haddock-library.version == "1.11.0";
>      doJailbreak super.haddock-library;
>    tree-sitter = doJailbreak super.tree-sitter; # containers <0.7, filepath <1.5
> +  # containers <0.7, extra <1.8, and test scripts need the built executable on PATH.
> +  qhs = warnAfterVersion "0.4.1" (
> +    unmarkBroken (appendPatch ./patches/qhs-0.4.1-ghc-9.10.patch super.qhs)
> +  );

(I unresolved this thread, because you marked it resolved without commenting or acting on it)

To be clear - after the issue is created it should also be linked in a code comment here. See a lot of other examples where we do it like that.
