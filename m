From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Thu, 21 Aug 2025 17:26:49 +0000
Message-ID: <435535.rc2291716492@nixpkgs.nixlore.dev>
In-Reply-To: <435535.patch.c1b06db57b31@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.patch.c1b06db57b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2291716492
X-GitHub-Login: MattSturgeon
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

> Instead of uploading the outpaths as artifact, this uploads them via cachix.

Q: is most of the work calculating outpaths done at eval time or build time?

To state the obvious: binary substitution like cachix only caches build-time work; we still have to do the same work evaluating the derivation(s) so that we know what to build (_or fetch_).

I suspect it's just a confusing name, but "outpaths" _sounds_ (at a cursory level) like something that'd be evaluated rather than built.

---

Or are we kinda cheating here, by doing an eval nested within a build sandbox? Looking at the args [passed in here](https://github.com/NixOS/nixpkgs/pull/435535/commits/b25821b3395a1a1a306b00c3f8df22f7cd5a2f7a#diff-9e3f5fe38ce802f0ce30f02c0431fec7354f8f5c8a5716b3bcf8f990e2afd8b1R146-R150), that seems to be what's happening.
