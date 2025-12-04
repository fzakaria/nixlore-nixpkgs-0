From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Thu, 04 Dec 2025 11:05:20 +0000
Message-ID: <467550.rc2588588943@nixpkgs.nixlore.dev>
In-Reply-To: <467550.rc2586399245@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.rc2586399245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2588588943
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,13 @@ with haskellLib;
> [...]
>    ] (doJailbreak super.http2-client);
>  
> +  # Needs tls >= 2.1.10
> +  http2-tls = super.http2-tls.override { tls = self.tls_2_1_12; };
> +
> +  # Relax http2 version bound (5.3.9 -> 5.3.10)
> +  # Tests fail with duplicate IsLabel instance error
> +  grapesy = dontCheck (doJailbreak super.grapesy);

Yeah, a link to the upstream issue should then be added to the code comment.
