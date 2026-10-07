From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: boost191 -> boost192
Date: Wed, 07 Oct 2026 16:38:45 +0000
Message-ID: <571409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571409
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase of the old #570255 (closed as a near-duplicate of #563790, which
added `boost192` but did not bump the default) onto current master, which
already has `boost192` via #563790. This PR only bumps the default.

Targets `staging` since bumping the default `boost` is a mass rebuild per
`CONTRIBUTING.md`'s branch conventions.

Motivation: `openroad`'s `dbSta` test suite segfaults inside Boost.JSON's
array allocator when built with the current default `gcc16` + `boost` 1.91
(a GCC 16 miscompilation of Boost.JSON 1.91's internal array code), which
breaks `librelane` since it depends on `openroad`. This surfaces as a
spurious failure report on unrelated bot PRs like #570100, and on #566725.
Fixed upstream in Boost 1.92. Full bisection (1.91+gcc15 passes,
1.91+gcc16 segfaults, 1.92+gcc16 passes) was done for the original PR.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

Not built locally — this touches the default `boost`, which is a large
rebuild out of scope for a local build here. `openroad` and `librelane`
were previously verified to build and pass their test suites against
`boost192` specifically (see the old #570254); CI will validate the
actual mass rebuild.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
This contribution involved substantial use of Claude Code (Claude Sonnet 5): investigation/bisection of the root cause and drafting the patch. I (gonsolo) reviewed the diff before submitting.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571409
base-commit: 5aac6fd205583490b9bd036f227bca2ce94a1473
