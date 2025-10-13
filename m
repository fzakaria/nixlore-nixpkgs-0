From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 05:01:48 +0000
Message-ID: <445672.rc2425222508@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2425222508
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
> @@ -67,4 +79,64 @@ with haskellLib;
> [...]
> +
> +  # javascript-unknown-ghcjs-ghc-9.12.2: could not execute: hspec-discover
> +  http-types = dontCheck super.http-types;
> +
> +  # *** Failed! Exception: 'createPipeInternal: unsupported operation (Operation is not supported)' (after 1 test):
> +  QuickCheck = dontCheck super.QuickCheck;
> +
> +  # SyntaxError: Invalid or unexpected token

This one really looks like a bug in the generated js, but there are a few other suspicious ones. 
Will circle back (maybe not on this PR)
