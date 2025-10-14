From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 16:23:53 +0000
Message-ID: <451926.rc2429768749@nixpkgs.nixlore.dev>
In-Reply-To: <451926.patch.7ed2c7e297db@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev> <451926.patch.7ed2c7e297db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#discussion_r2429768749
X-GitHub-Login: MattSturgeon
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

Q: why are we able to remove this? I don't see where this test is being moved to; initially I assumed it was being combined into the "main" eval step.
