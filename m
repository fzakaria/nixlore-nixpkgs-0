From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Fri, 17 Apr 2026 09:23:24 +0000
Message-ID: <509875.rc3099161134@nixpkgs.nixlore.dev>
In-Reply-To: <509875.rc3078758214@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev> <509875.rc3078758214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875#discussion_r3099161134
X-GitHub-Login: MattSturgeon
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

The updated PR seems fine as an interim solution.

My preferred long-term solution would be to refactor the nixos-manual so that we can build it using ci-pinned packages, like we do for the nixpkgs manual.

Is there a reason why that'd make less sense for the NixOS manual than the Nixpkgs manual?
