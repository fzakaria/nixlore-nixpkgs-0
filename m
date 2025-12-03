From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Wed, 03 Dec 2025 19:48:01 +0000
Message-ID: <467550.rc2586405557@nixpkgs.nixlore.dev>
In-Reply-To: <467550.patch.75bdc641bc38@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.patch.75bdc641bc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2586405557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,13 @@ with haskellLib;
>      })
>    ] (doJailbreak super.http2-client);
>  
> +  # Needs tls >= 2.1.10
> +  http2-tls = super.http2-tls.override { tls = self.tls_2_1_12; };

We should add some kind of warning here, so that we catch this when it's not needed anymore. I think the most likely thing to happen is that we update stackage and the right `tls` is already included - so we should throw a warning once `self.tls`'s version >= 2.1.10?
