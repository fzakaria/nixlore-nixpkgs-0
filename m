From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows: harden against cachix token extraction
Date: Mon, 10 Nov 2025 14:19:32 +0000
Message-ID: <460358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460358
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent security report triggered another analysis of how secure our secrets in CI currently are, and where we execute untrusted code. One thing that I previously neglected is the ability to extract secrets while *evaluating untrusted nix code*. To consistently prevent that, we'll need to set `restrict-eval = true`. This PR does that and adds some refactoring to make sure this is re-used everywhere.

Together with this PR, we are rotating the cachix auth token and are also clearing the cache. The simplest way to do that is to just create a new cachix cache, which also has the benefit of moving away from an individually-owned-cache to an org-owned cache. For that purpose, I created a "nixpkgs-ci" org on cachix and will invite the @NixOS/nixpkgs-ci members to it. This way the team has control in case secrets need to be rotated in the future or similar.

With opening this PR, I removed the old `CACHIX_AUTH_TOKEN` secret. This means that all CI will temporarily run without cache, until this PR is merged. That's fine, because it should not break things in principle - just make them slower a bit.

## Things done

- [x] Tested in my fork.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/460358
base-commit: 7c5cdd87661f959e05a3f2498a89a7a6d07f92a6
