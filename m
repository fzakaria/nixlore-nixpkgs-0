From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Thu, 21 Aug 2025 19:42:20 +0000
Message-ID: <435535.rc2291972670@nixpkgs.nixlore.dev>
In-Reply-To: <435535.rc2291716492@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.rc2291716492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2291972670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -71,8 +71,6 @@ jobs:
>      # to not interrupt main Eval's compare step.
>      continue-on-error: ${{ matrix.version != '' }}
>      name: ${{ matrix.system }}${{ matrix.version && format(' @ {0}', matrix.version) || '' }}
> -    outputs:
> -      targetRunId: ${{ steps.targetRunId.outputs.targetRunId }}

Yes, we have that nested thing, so:
- The Nix installed via cachix/install-nix-action, running on the GHA runner is the *outer Nix*.
- The Nix running inside the sandbox, its version defined via ci/pinned nixpkgs is the *inner Nix*.
- The outer Nix *evaluates* the `ci -A eval.singleSystem` derivation. This evaluation *always* happens, before and after this change.
- The outer Nix *builds* the `ci -A eval.singleSystem` derivation. This build only happens when the build result can't be found on cachix.
- The build result of that is a json file of "outpaths". These outpaths are the `/nix/store/...` paths for all the packages in Nixpkgs.
- These are created during the build inside the sandbox by the inner Nix. This "creation" is the actual "Eval" that we always talk about.
- Inner Nix *only evaluates* and never builds anything.

Most of the work happens at the *inner eval step*. This takes a few minutes. The outer eval takes a few seconds only (and has become faster due to the move of the checkouts onto tmpfs).

Thus, yes outpaths are *both* build *and* evaluated, depending on perspective :)
