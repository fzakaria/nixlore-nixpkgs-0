From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages.ede: disable tests
Date: Sun, 01 Nov 2026 13:25:57 +0000
Message-ID: <572089.rc4435812202@nixpkgs.nixlore.dev>
In-Reply-To: <572089.rc4229433069@nixpkgs.nixlore.dev>
References: <572089@nixpkgs.nixlore.dev> <572089.rc4229433069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572089#discussion_r4435812202
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1728,6 +1728,9 @@ with haskellLib;
>    # Avoids infinite recursion
>    hspec-core = dontCheck super.hspec-core;
>  
> +  # https://github.com/brendanhay/ede/pull/61
> +  ede = lib.pipe super.ede [ markUnbroken dontCheck ];

The script has been fixed in #581743. You can rebase on latest master after its merge *reached haskell-updates* and then run the script again, which should bring this PR into a mergable state.
