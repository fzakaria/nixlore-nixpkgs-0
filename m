From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-chain: 0-unstable-2025-03-25 -> 0.0.15, fix build
Date: Mon, 09 Nov 2026 19:13:30 +0000
Message-ID: <585644.rc4516858398@nixpkgs.nixlore.dev>
In-Reply-To: <585644.rc4516772426@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev> <585644.rc4516772426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644#discussion_r4516858398
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -32,13 +33,19 @@ rustPlatform.buildRustPackage {
> [...]
> +    libgit2
>      libz
>      openssl
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace tests/pr.rs \
> +      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'

This is inside of rust string, not in a separate executable script file: https://github.com/dashed/git-chain/blob/master/tests/pr.rs#L20
