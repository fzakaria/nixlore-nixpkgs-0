From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Deprecation warnings for maintainerless leaf packages
Date: Tue, 30 Jun 2026 16:14:56 +0000
Message-ID: <531180.c4845632970@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180#issuecomment-4845632970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR is not entirely done just yet, the fundamentals are looking really good right now. After https://github.com/NixOS/nixpkgs/pull/533376 and https://github.com/NixOS/nixpkgs/pull/537051 (which this PR includes as the first commit right now), as well as some commits in here, all treewide changes needed are fully checked by CI. While some errors aren't ideal just yet, they can be improved still.  

Since I'm leaving Tweag after today, I won't have as much time to work on this anymore. In case I'm not able to finish this myself, here's the main bits of context to know:
- This still depends on this messy but functional [nixpkgs-vet](https://github.com/tweag/nixpkgs-vet/tree/maintainerless-leafs) branch. That currently serves as a PoC, but before this PR can be merged, the nixpkgs-vet changes need to be upstreamed, released and landed in Nixpkgs with a `ci/pinned.json` bump
- After rebasing, make sure to run the above `nixpkgs-vet` version, I use:
  ```
  cargo run --release -- --base tests/empty-base/main ~/src/nixpkgs
  ```

  - If it gives NPV-180 as an error, add `meta.hasNoMaintainersButDependents = true;` to the respective package
  - For NPV-18{1-3}, remove `meta.hasNoMaintainersButDependents`
- Furthermore after rebasing, run `nix-build ci -A eval.singleEval` (it's also what CI does already)
  - If you get an abort like "not allowed internally in Nixpkgs", check the stack trace to find the package that depends on the internally disallowed package. To resolve, either remove the dependency on the disallowed package or remove the problem on the disallowed package itself.
  - If you get maintainerless warnings (which fail CI), add `meta.hasNoMaintainersButDependents` to the maintainerless packages (generally these are non-exposed locally-defined packages)
- Sometimes packages inherit `meta` from another package, in which case `meta = other.meta // { hasNoMaintainersButDependents = true/false; }` is necessary to address CI failures.
- The only known cases of `nixpkgs-vet` not being able to detect dependents (and can therefore wrongly require removal of `hasNoMaintainersButDependents`) is when package sets are used with `lib.attrValues`. See the "treewide: Add requiresMaintainers where necessary" commit for some examples of this, as well as package sets that are generated (which don't need maintainers nor a deprecation warning, even if they don't have any dependents).
- CI fails right now, but can be easily made to pass by following the above

Furthermore, the PR description has a lot of general info and the remaining TODOs.
