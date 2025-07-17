From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/build: avoid downloading from cachix
Date: Thu, 17 Jul 2025 15:08:14 +0000
Message-ID: <426125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids downloading results from cachix, when they don't need to be rebuild, which just wastes time and resources. At the same time we run both x86_64-darwin and aarch64-darwin on a single darwin runner, potentially via Rosetta. This is due to the [upcoming deprecation of x86_64-darwin runners](https://github.blog/changelog/2025-07-11-upcoming-changes-to-macos-hosted-runners-macos-latest-migration-and-xcode-support-policy-updates/) for GHA, but also saves quite some resources.

The runtime for the 4 jobs changes as follows:
- x86_64-linux: 2:41 -> 2:27
- aarch64-linux: 1:05 -> 0.59 (had to rebuild the nixpkgs manual, not sure whether something is off there - this would be lower once merged)
- x86_64-darwin: 3:29 -> *gone*
- aarch64-darwin: 1:54 -> 1:30

The numbers are quite noisy from run to run, especially for the darwin runner. These have much slower network. The numbers include the first two commits, which are from #432516.

## Things done

- [x] Tested in CI in this PR via `pull_request`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/426125
base-commit: 100f78b5e969452c38f60acd29b55b1fe7e9cebd
