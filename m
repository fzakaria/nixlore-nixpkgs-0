From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval/compare: handle missing packages
Date: Mon, 01 Sep 2025 13:56:37 +0000
Message-ID: <439198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all packages that are reported as changed will actually exist on the platform that the maintainers are collected on.

This is the case for some attributes that are only available on Darwin or explicitly set to `null` on Linux. By filtering out packages without maintainers, these are ignored - and we should potentially get a small performance improvement as well.

Fixes https://github.com/NixOS/nixpkgs/pull/438652#issuecomment-3242137867 and should hopefully make CI on staging-next green again.

---

The CI failure was https://github.com/NixOS/nixpkgs/actions/runs/17377113706/job/49326131217. The run on the previous commit was this https://github.com/NixOS/nixpkgs/actions/runs/17369117763/job/49301365388. The latter shows 3 kinds of traces originating in the now removed code:
- `trace: [...] exists but is null`: these are very special cases, `elf-header` and `libintl` here. These are set to `null` and passed around like this to effectively disable them. This should, in theory, be solved differently, but that's certainly out of scope for this PR.
- ` trace: Failed to locate [...].`: most of these are about package additions. These will be filtered out with the changes in #438652, so nothing to worry about anymore.
- `trace: Failed to locate tests.stdenv.hooks.no-broken-symlinks.[...].`: These are only added to the attrset for Darwin & BSDs, so just don't have an attribute on Linux. They appear as changed packages on Darwin, then can't be looked up for maintainers on Linux.

## Things done

- [x] Tested parts of it locally.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/439198
base-commit: c5acf065a781e0ca32dd733a14cee7a007b7d024
