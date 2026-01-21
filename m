From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable object determinism by default
Date: Wed, 21 Jan 2026 18:36:10 +0000
Message-ID: <481942.rc2713858917@nixpkgs.nixlore.dev>
In-Reply-To: <481942.patch.77be50b9bdd0@nixpkgs.nixlore.dev>
References: <481942@nixpkgs.nixlore.dev> <481942.patch.77be50b9bdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481942#discussion_r2713858917
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -389,6 +331,7 @@ let
>        "-A64M"
>        "-RTS"
>      ]))
> +    (optionalString objectDeterminism (makeGhcOptions [ "-fobject-determinism" ]))

There is no need to add it as an empty string to the list, right? You could just use the same `optionals ...` pattern that is used further down?
