From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Fri, 15 May 2026 15:23:22 +0000
Message-ID: <520522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
The old re-discovery approach in review.yml has two stacked races:

Race 1: `listPullRequestsAssociatedWithCommit` against our repo for a fork PR's head SHA is unreliable. It can return nothing, unrelated PRs, or the correct PR, depending on whether the commit has reached a branch in our repo (usually only post-merge).

Race 2: `listReviews` on a just-submitted review may not include it yet due to listing lag.

Both need to resolve within ~30s; losing either silently no-ops. That's why EYES on review-body merge commands never worked for fork PRs, and dismissed-CI-review minimization was hit-or-miss.

## Example failures in production
- [Merge bot on r-ryantm's PR](https://redirect.github.com/NixOS/nixpkgs/pull/519475#pullrequestreview-4274628508) (Notice how there is no EYES reaction from `nixpkgs-ci`)
- [Another merge bot on r-ryantm PR](https://redirect.github.com/NixOS/nixpkgs/pull/515727#pullrequestreview-4214561544) (Same symptom)
- [`github-actions[bot]`'s review failed to be minimized (1)](https://redirect.github.com/NixOS/nixpkgs/pull/516164#pullrequestreview-4216626701) (Notice how `@Scrumplex` dismissed the review but it did not get minimized)
- [`github-actions[bot]`'s review failed to be minimized (2)](https://redirect.github.com/NixOS/nixpkgs/pull/516232#pullrequestreview-4216834788) (Again, dismissed by `@marcin-serwin` but no minimization happens)

## The dance around this
Instead of relying on GitHub's API, we ship the data that `review.yml` needs from `reviewed.yml` in the form of an artifact that `review.yml` can pick up (via workflow_run hand-off) and use. This gives us 100% correctness and decouples us from the unstable API.

## Little note
TBH this is only a consistency fix and isn't really important in terms of nixpkgs' functionality, but I find that it sometimes annoys me, so I'm here to propose a fix. This somehow took my entire day since the failure mode is so specific that I had to replicate the nixpkgs CI environment, but with that aside, this works in my CI testing repo. I am happy to fix if I missed anything, just tell me!

Oh, and in terms of artifacts, I think it's pretty insignificant because the size is very small and I've set the retention to only 1 day.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520522
base-commit: 1ae433e151aebe9bb24702830af80b6812333042
