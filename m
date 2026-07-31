From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: use rust-jemalloc-sys to fix 16k pagesize
Date: Fri, 31 Jul 2026 01:01:53 +0000
Message-ID: <547511.rc3687317223@nixpkgs.nixlore.dev>
In-Reply-To: <547511.rc3686851166@nixpkgs.nixlore.dev>
References: <547511@nixpkgs.nixlore.dev> <547511.rc3686851166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547511#discussion_r3687317223
X-GitHub-Login: flokli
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

It doesn't affect only arm, there's also non-aarch64 hardware available with bigger page sizes. Generally nixpkgs doesn't conditionalize on arches if not absolutely necessary (to prevent specific arch builds from silently breaking, patches bitrotting etc).

Using `rust-jemalloc-sys` as a `buildInput` when rust jemalloc is used automatically brings a consistent jemalloc, for all arches, which just happens to also have the fix for larger pagesizes.
