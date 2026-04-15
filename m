From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Wed, 15 Apr 2026 10:26:45 +0000
Message-ID: <509875.rc3085744952@nixpkgs.nixlore.dev>
In-Reply-To: <509875.rc3078758214@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev> <509875.rc3078758214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875#discussion_r3085744952
X-GitHub-Login: m1-s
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

I think thats true for the nixpkgs manual but not for the nixos manual.

```nix
manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
manual-nixpkgs = (import ../doc { inherit pkgs; });
```

In the nixos/release.nix `nixpkgs` is declared as:

```nix
  nixpkgs ? {
    outPath = cleanSource ./..;
    revCount = 708350;
    shortRev = "gfedcba";
  },
```

So I assume the nixos manual uses the current state that is in the PR. Is rebuilding the nixos manual feasible in PRs to staging-nixos or does it cost too much resources? Do we only want to allow staging-nixos or all secondary branches?
