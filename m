From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Wed, 22 Jul 2026 09:30:39 +0000
Message-ID: <541797.c5044187743@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5044187743
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't change anything between the two builds (besides formatting). The previous `why3find` failure seems to be a flaky test in the `checkPhase`.

The only direct errors that remain (multinomials and ssprove) are the same:

```
Error: Required library fingroup matches several files in path (found
/nix/store/4dq4m8icxggbvx3hlsyss2sfa23spbsv-rocq9.1-mathcomp-finite-group-2.5.0/lib/coq/9.1/user-contrib/mathcomp/fingroup/fingroup.vo and
/nix/store/71nah77c2izl686m7i44qfm43g2m6k3r-rocq9.1-mathcomp-fingroup-2.5.0/lib/coq/9.1/user-contrib/mathcomp/fingroup/fingroup.vo).
```

Some help from @proux01 on how to proceed here would be welcome. I had to reintroduce some packages that were deleted in the `rocq-modules/` version of `mathcomp` because they are still used by some of the packages in the `coqPackages` / `rocqPackages` sets for Rocq >= 9, but this is also what leads to this failure.

More generally, do you think there is any hope to merge the mathcomp derivations from `coq-modules/` and `rocq-modules/` like I did as an example for `bignums`?

Other than this, the PR is ready for review.
