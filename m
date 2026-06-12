From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] [WIP] Deprecation warnings for maintainerless leaf packages
Date: Fri, 12 Jun 2026 23:05:30 +0000
Message-ID: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements part of the approved NixOS/rfcs#180 ([rendered](https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md)): Adding warnings to packages that both have no maintainers and are (definitely) leaf packages.

The goal of this is to either prompt users of packages to become maintainers, or to drop the packages if that doesn't happen.

With this PR, I invite you to try out this branch in your own NixOS configuration and report how well it works. Note that the branch is outdated by about a month, so don't actually deploy your machines with this :)

## How it works

- Adds a check to CI that ensures that `meta.hasNoMaintainersButDependents` for accessible packages is set _only_ if the package has no maintainers and the package attribute is referenced anywhere in Nixpkgs outside of the package definition itself
  - The code for this is not yet included here, it's WIP but working: https://github.com/tweag/nixpkgs-vet/tree/maintainerless-leafs
- Enables maintainerless deprecation warnings by default for packages that have no maintainers and where `meta.hasNoMaintainersButDependents` is not set.

Some consequences are:
- It is not perfect: If `{}.hello` appears somewhere and `pkgs.hello` is maintainerless, CI requires `pkgs.hello.meta.hasNoMaintainersButDependents` to be set. Imo this is fine because it's only annoying for maintainerless packages.
- If `hello` is a maintainerless leaf package and a PR adds it as a dependency to another package, that PR will also have to set `hello.meta.hasNoMaintainersButDependents`. Similarly it needs to be unset again if the dependency is removed again.

Most notably this approach causes effectively _no additional burden for committers_, and instead pushes all the continuous maintenance to package maintainers via CI.

## FAQ

- Why not `meta.hasNoMaintainersNorDependents`? Because
  - It would create would create a larger diff, and wouldn't allow listing unmaintained non-leaf packages by grepping
- Why not `meta.hasNoDependents`/`meta.isLeaf`? Because:
  - It would cause churn for maintained packages as well
- Why not have a ~weekly evaluation of which packages are leafs and expose that information into Nixpkgs so it can add warnings automatically? Because
  - This is extra regular work for committers
  - There's no universal way to add warnings to arbitrary packages that doesn't add a big performance overhead
  - It means eval warnings are out of date by up to a week
- Why not warn for all maintainerless packages in `environment.systemPackages`? This would be much easier to implement, because there's no need to check whether packages are leafs. Because:
  - Does not warn for non-systemPackages uses, including:
    - Development environments
    - During Nixpkgs testing using `nix-build -A` and co.
    - Library packages that wouldn't make sense to add to systemPackages, such as pythonPackages or C libraries
  - Consequently, without warning all users about it, this does not enable eventual removal of maintainerless packages from Nixpkgs as [laid out by RFC 180](https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md#unmaintained-packages)
  - Unable to use `meta.problems` -> need another separate mechanism for triggering warnings and changing severities
- Why not determine which packages are leafs by using a full Nixpkgs evaluation, e.g. using `nix-eval-jobs --show-input-drvs` and checking which derivations are not `inputDrvs` of any other derivations? Because:
  - This would give false positives about leaf packages, because it can't detect references from NixOS modules (and possibly more). If we want automation to be able to eventually remove leaf packages, we need to minimise false positives, which are almost inexistent with the approach here
  - Doing this for all PRs would slow down Nixpkgs evaluation a lot (at least currently, it should be fixable, see [here](https://github.com/NixOS/rfcs/pull/180#issuecomment-3984791548))

## TODO
- [x] Set `meta.hasNoMaintainersButDependents = true` where needed. This was assistent with [ast-grep](https://ast-grep.github.io/) to satisfy the below two points
- [x] Ran the [nixpkgs-vet branch](https://github.com/tweag/nixpkgs-vet/tree/maintainerless-leafs) on this Nixpkgs branch successfully. CC @NixOS/nixpkgs-ci 
- [x] Ensure that CI catches when non-top-level packages give maintainterless deprecation warnings.
- [x] Ensure that CI catches internal use of problematic dependencies: https://github.com/NixOS/nixpkgs/pull/533376 and https://github.com/NixOS/nixpkgs/pull/537051, this PR is based on top of those
- [x] Evaluated my own NixOS configuration to ensure only warnings for unmaintained leaf packages I'm using are triggered
- [ ] Improve error messages
- [ ] Get some stats on number of affected packages, and differences between approaches
- [ ] Settled on the details of how `hasNoMaintainerButDependents` and co. should be named, as well as error messages
- [ ] Make a Discourse post for more noise
- [ ] Consider whether third-party tooling will have problems with this
- [ ] Cleaned up and merged the nixpkgs-vet code
- [ ] Wrote documentation and release notes

_No_ AI tools were used to create this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531180
base-commit: ac966dbbf8627977ac9c4db94e5b9c71745d9754
