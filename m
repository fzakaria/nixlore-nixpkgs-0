From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Tue, 14 Apr 2026 10:27:35 +0000
Message-ID: <509875.rc3078785688@nixpkgs.nixlore.dev>
In-Reply-To: <509875.rc3078758214@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev> <509875.rc3078758214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875#discussion_r3078785688
X-GitHub-Login: vcunat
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

It certainly seems an overkill to build the manual when targeting `staging` or `staging-25.11`.
