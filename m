From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Thu, 24 Jul 2025 17:49:56 +0000
Message-ID: <427724.rc2229173593@nixpkgs.nixlore.dev>
In-Reply-To: <427724.patch.b523f257ac01@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev> <427724.patch.b523f257ac01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#discussion_r2229173593
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -56,7 +86,8 @@ jobs:
>          run: |
>            nix-build untrusted/ci -A eval.singleSystem \
>              --argstr evalSystem "$MATRIX_SYSTEM" \
> -            --arg chunkSize 10000 \
> +            --arg chunkSize ${{ matrix.chunkSize }} \
> +            --argstr nix ${{ matrix.nix }} \

Right. I renamed that thing to `nixPath`....
