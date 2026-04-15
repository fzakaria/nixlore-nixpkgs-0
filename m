From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Wed, 15 Apr 2026 21:13:51 +0000
Message-ID: <509875.rc3089404200@nixpkgs.nixlore.dev>
In-Reply-To: <509875.rc3078758214@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev> <509875.rc3078758214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875#discussion_r3089404200
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -83,9 +83,7 @@ jobs:
>          run: echo "${{ matrix.systems }}" | xargs -n1 nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system
>  
>        - name: Build NixOS manual
> -        if: |
> -          contains(matrix.builds, 'manual-nixos') && !cancelled() &&
> -          contains(fromJSON(inputs.baseBranch).type, 'primary')
> +        if: contains(matrix.builds, 'manual-nixos') && !cancelled()

Without checking, I assume `staging-nixos` is fine (as that should not contain mass rebuilds of packages, only tests, which building the manual should not require). `staging` (and `staging-2x.xx`) will be problematic (building the manual will probably time out most of the time). `staging-next` (and `staging-next-2x.xx`) are probably somewhat better than `staging` (as the packages needed to build the manual will likely be cached much of the time), but still quite problematic (would still block valid merges due to timeouts).

The other secondary branch is `haskell-updates`; not sure about the tradeoff for that.
