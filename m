From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 17:06:26 +0000
Message-ID: <435929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first two commits follow up on https://github.com/NixOS/nixpkgs/pull/435547#issuecomment-3211825861 and https://github.com/NixOS/nixpkgs/pull/435547#issuecomment-3214689915.

The last commit improves the "requiredness" of the owners check. The commit message:

> The owners check is not reproducible, because it depends on the state of the NixOS org on GitHub. [Owners can rename their accounts](https://github.com/NixOS/nixpkgs/pull/435327) or they can leave the organisation and [access to Nixpkgs can be removed from teams](https://github.com/NixOS/org/issues/152). All of this breaks the owners check for reasons unrelated to the PR at hand.
>
> This PR makes the check for the owners file conditionally required: Only when the ci/OWNERS file is actually modified a failed check will block merging the PR. When that's not the case, the check will still fail visibily in the checklist, but the failure can be ignored.
>
>This is especially relevant for the Merge Queue, which should not be entirely blocked whenever any of these events happen.
>
> Also, it allows passing the checks in a fork when testing, where the owners check will *always* fail, because the respective teams and members are never part of the "user org" that a fork is.

## Things done

- [x] Tested the PR workflow in my fork, did *not* test the Merge Group workflow again.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435929
base-commit: 053accab73732272e3a2f6736b064fd9e150e7e6
