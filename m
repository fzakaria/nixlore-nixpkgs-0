From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] actions/checkout: manually fetch ci/pinned.json patch
Date: Wed, 21 Jan 2026 23:09:05 +0000
Message-ID: <482470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482470
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#480395 does not seem to be enough to resolve CI issues for #480141, yet. Despite testing #480395 thoroughly, it seems that in #480141 we run into issues with shallow clones, thin fetch-packs, and missing base objects:
```
fatal: pack has 2888 unresolved deltas
fatal: fetch-pack: invalid index-pack output
128
Error: Unhandled error: 128
```
In a shallow clone, `git fetch` may fail to apply thin packs due to missing base objects.

We typically don't notice this with first-parent commits and prospective merge commits, but it seems fairly common with arbitrary PR-branch commits.

In this instance we don't need the full commit data, we only need to apply its diff as a patch. So fetch the diff from GitHub's API and apply using `git apply`.

This partially reverts commit 4787f35ede84f01e57d649ca694070516db8032e from https://github.com/NixOS/nixpkgs/pull/480395

## Things done

- [x] Tested
  - https://github.com/NixOS/nixpkgs/actions/runs/21230072856?pr=480436
  - https://github.com/NixOS/nixpkgs/actions/runs/21231124509?pr=480436
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482470
base-commit: 489513c1716bc40702068ed4a86dd7378d6f8349
