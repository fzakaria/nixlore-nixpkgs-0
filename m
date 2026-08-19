From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 07:07:56 +0000
Message-ID: <554040.rc3810795664@nixpkgs.nixlore.dev>
In-Reply-To: <554040@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3810795664
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2382,4 +2382,7 @@ builtins.intersectAttrs super {
>              self.${new};
>        }
>      )
> +  // {
> +    nixfmt = throw "haskell.packages.*.nixfmt has been removed as it is deprecated and unmaintained. Consider using nixfmt instead."; # Added 2026-08-18
> +  }

I think this probably belongs in `configuration-common.nix` instead. It's not specific to the Nix environment, but specific to the upstream package which is deprecated.
