From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 17:46:39 +0000
Message-ID: <451926.rc2429984965@nixpkgs.nixlore.dev>
In-Reply-To: <451926.rc2429768749@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev> <451926.rc2429768749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#discussion_r2429984965
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -115,36 +118,18 @@ jobs:
> [...]
> -      - name: Evaluate the ${{ matrix.system }} attribute paths at the target commit
> -        if: inputs.targetSha
> -        env:
> -          MATRIX_SYSTEM: ${{ matrix.system }}
> -        run: |
> -          nix-build nixpkgs/trusted/ci --arg nixpkgs ./nixpkgs/trusted-pinned -A eval.attrpathsSuperset \
> -            --argstr evalSystem "$MATRIX_SYSTEM" \
> -            --argstr nixPath "nixVersions.latest"

This is not a "test" per se, this is just the [first step of eval](https://github.com/NixOS/nixpkgs/blob/master/ci/eval/default.nix#L47). If we don't build it separately before, it will be built as part of the next step, because that step default to this anyway:

https://github.com/NixOS/nixpkgs/blob/1506cdec761c807472327bd6ec28836a1a09dc03/ci/eval/default.nix#L80-L81

The way this worked before was, that the second step's input just evaluated to the same outpath - so that thing was already built. Now it is not, and will be built as part of the second step.

Hopefully that explains it better?
