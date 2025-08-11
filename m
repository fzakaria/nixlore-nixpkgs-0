From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build: avoid downloading from cachix
Date: Mon, 11 Aug 2025 14:53:46 +0000
Message-ID: <426125.rc2267037181@nixpkgs.nixlore.dev>
In-Reply-To: <426125.patch.56d29bbae176@nixpkgs.nixlore.dev>
References: <426125@nixpkgs.nixlore.dev> <426125.patch.56d29bbae176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426125#discussion_r2267037181
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -66,31 +66,33 @@ jobs:
>            name: nixpkgs-ci
>            authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
>  
> +      - run: nix-env --install -f pinned -A nix-build-uncached

I wonder: is `nix-build-uncached` the same thing that https://github.com/Mic92/nix-fast-build uses under the hood?

EDIT: doesn't look like it
