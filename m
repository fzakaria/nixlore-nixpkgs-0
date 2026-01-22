From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable object determinism by default
Date: Thu, 22 Jan 2026 08:37:29 +0000
Message-ID: <481942.rc2715853274@nixpkgs.nixlore.dev>
In-Reply-To: <481942.patch.77be50b9bdd0@nixpkgs.nixlore.dev>
References: <481942@nixpkgs.nixlore.dev> <481942.patch.77be50b9bdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481942#discussion_r2715853274
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -203,6 +155,7 @@ in
>    postFixup ? null,
>    shellHook ? "",
>    coreSetup ? false, # Use only core packages to build Setup.hs.
> +  objectDeterminism ? lib.versionAtLeast ghc.version "9.12",

Sorry, for the piece-meal feedback: Should this be something like `enableObjectDeterminism` instead? That seems more consistent with the other flags.
