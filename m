From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable object determinism by default
Date: Thu, 22 Jan 2026 08:35:17 +0000
Message-ID: <481942.rc2715846171@nixpkgs.nixlore.dev>
In-Reply-To: <481942.rc2713858917@nixpkgs.nixlore.dev>
References: <481942@nixpkgs.nixlore.dev> <481942.rc2713858917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481942#discussion_r2715846171
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -389,6 +331,7 @@ let
>        "-A64M"
>        "-RTS"
>      ]))
> +    (optionalString objectDeterminism (makeGhcOptions [ "-fobject-determinism" ]))

ha, indeed, much bettter, I wasn't thinking (though in my defense the `optionalString` pattern is _also_ used in this file ;) )
