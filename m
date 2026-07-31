From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: use rust-jemalloc-sys to fix 16k pagesize
Date: Fri, 31 Jul 2026 01:35:57 +0000
Message-ID: <547511.rc3687443992@nixpkgs.nixlore.dev>
In-Reply-To: <547511.rc3686851166@nixpkgs.nixlore.dev>
References: <547511@nixpkgs.nixlore.dev> <547511.rc3686851166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547511#discussion_r3687443992
X-GitHub-Login: SigmaSquadron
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

Sure. I don't particularly appreciate it when the special things exotic architectures need are added to the x86 build, as it increases the burden of maintenance, but if this ever breaks the x86 build it won't be too difficult to remove it.
