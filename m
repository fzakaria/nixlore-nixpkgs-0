From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openroad: pin to boost192 to fix dbSta segfault
Date: Wed, 07 Oct 2026 17:29:47 +0000
Message-ID: <571439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571439
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interim fix until the default boost is bumped to 1.92 (#571409, a mass
rebuild still pending review).

`openroad`'s default boost (1.91) + `gcc16` segfaults inside Boost.JSON's
array allocator (`boost::json::array::table::allocate`) during `dbSta`'s
cell-usage report test, breaking `openroad` and thus `librelane` (which
depends on it). This is a GCC 16 miscompilation of Boost.JSON 1.91's
internal array code, not a bug in OpenROAD's code — fixed upstream in
Boost 1.92. Full bisection (1.91+gcc15 passes, 1.91+gcc16 segfaults,
1.92+gcc16 passes) was done in the earlier #570254/#570255 PRs.

This pins just `openroad` to `boost192` (already available via #563790)
as a small, targeted fix, rather than waiting on the full default-boost
bump in #571409 which touches ~27k packages.

Fixes the `librelane` build failures seen on #570100 and #566725.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Additionally: confirmed `openroad`'s full CTest suite (7631/7631) passes with this pin, on current master, where it previously segfaulted.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
This contribution involved substantial use of Claude Code (Claude Sonnet 5): investigation/bisection of the root cause and drafting/verifying the patch. I (gonsolo) reviewed the diff and the build results before submitting.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571439
base-commit: 8ed9975e69a02e88cb90403c7b5391f6ca007c06
