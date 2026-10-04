From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] boost: boost191 -> boost192
Date: Sun, 04 Oct 2026 19:49:28 +0000
Message-ID: <570255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570255
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #570254 (`boost192: init at 1.92.0`) — this PR will show both
commits until that one merges, and is based on staging since it's a mass
rebuild (27357 linux / 11255 darwin rebuilds per the eval, per a bot
review on this PR requesting the base branch be changed from master).

Bumps the default `boost` from 1.91 to 1.92.

Motivation: `openroad`'s `dbSta` test suite segfaults inside Boost.JSON's
array allocator when built with the current default `gcc16` + `boost` 1.91
(a GCC 16 miscompilation of Boost.JSON 1.91's internal array code), which
breaks `librelane` since it depends on `openroad`. This was surfacing as a
spurious failure report on unrelated bot PRs like #570100. Fixed upstream
in Boost 1.92; see #570254 for the full bisection (1.91+gcc15 passes,
1.91+gcc16 segfaults, 1.92+gcc16 passes).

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
were verified to build and pass their test suites against `boost192`
specifically before opening this PR (see #570254); CI will validate the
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
This contribution involved substantial use of Claude Code (Claude Sonnet 5): investigation/bisection of the root cause (see #570254) and drafting the patch. I (gonsolo) reviewed the diff before submitting.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570255
base-commit: 9ee544c63de56973093d5321144fb5c16f9c1bf5
