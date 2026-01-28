From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: fix some pkgsCross.ucrt64 packages
Date: Wed, 28 Jan 2026 10:47:49 +0000
Message-ID: <481185.rc2736054754@nixpkgs.nixlore.dev>
In-Reply-To: <481185.rc2701888859@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev> <481185.rc2701888859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185#discussion_r2736054754
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -281,7 +281,7 @@ with haskellLib;
>      # vector-0.13.2.0 has a doctest < 0.24 constraint
>      jailbreak = true;
>      # inspection-testing doesn't work on all archs & ABIs
> -    doCheck = !self.inspection-testing.meta.broken;

We do have a helper function precisely because of this problem: `dontCheckIf`. May we should do `vector = lib.pipe ... [ ]` and use that.
