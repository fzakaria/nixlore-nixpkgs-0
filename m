From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: use rust-jemalloc-sys to fix 16k pagesize
Date: Fri, 31 Jul 2026 14:20:38 +0000
Message-ID: <547511.rc3691070150@nixpkgs.nixlore.dev>
In-Reply-To: <547511.rc3686851166@nixpkgs.nixlore.dev>
References: <547511@nixpkgs.nixlore.dev> <547511.rc3686851166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547511#discussion_r3691070150
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -70,15 +71,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      libnftnl
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      darwin.libpcap
> -    ];
> +  buildInputs = [
> +    rust-jemalloc-sys
> +  ]

(It's also not good practice to conditionalize things that don't need to be conditionalized.  This leads to divergence between different platforms, and makes it far more difficult for people working on one platform to avoid accidentally breaking another.)
