From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.text-icu: disable homebrew flag
Date: Sun, 16 Nov 2025 09:33:24 +0000
Message-ID: <462106.rc2531778289@nixpkgs.nixlore.dev>
In-Reply-To: <462106.r3470004303@nixpkgs.nixlore.dev>
References: <462106@nixpkgs.nixlore.dev> <462106.r3470004303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462106#discussion_r2531778289
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1881,14 +1881,19 @@ with haskellLib;
> [...]
> +      testFlags = drv.testFlags or [ ] ++ [
> +        "-t"
> +        "!Test cases"
> +      ];
> +    }))
> +    # Don't use homebrew icu on macOS
> +    # https://github.com/NixOS/nixpkgs/issues/462046
> +    (appendConfigureFlags [ "-f-homebrew" ])

Just put this as a singular override in `configuration-darwin.nix`.
