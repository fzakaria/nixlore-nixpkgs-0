From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost192: init at 1.92.0
Date: Sun, 04 Oct 2026 19:49:15 +0000
Message-ID: <570254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570254
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Boost 1.92.0.

Also tightens the upper bound of the context-coroutine backport patch in
`generic.nix` to `< 1.92.0`, since that fix (boostorg/context#337) now ships
natively in 1.92.0 — the old `< 1.93.0` range caused a "patch already
applied" build failure for this version.

Motivation: while investigating why #570100 (a bot PR bumping `netgen-vlsi`)
reported `librelane` as failing to build, I found that `openroad`'s `dbSta`
test suite segfaults inside Boost.JSON's array allocator
(`boost::json::array::table::allocate`) when built with the current default
`gcc16` + `boost` 1.91 — a GCC 16 miscompilation of Boost.JSON 1.91's
internal array code, not a bug in OpenROAD's code. Confirmed with a
standalone reproducer isolating just the `value_from` call pattern used by
`dbSta::reportCellUsage()`:

| Boost | GCC | Result |
|---|---|---|
| 1.91 | 15 | pass |
| 1.91 | 16 | **segfault** |
| 1.92 | 16 | pass |

This PR only adds 1.92.0 as an available version; #570255 bumps the default
`boost` to 1.92, which is what actually fixes `openroad`/`librelane`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Additionally: built `openroad` and `librelane` against `boost192` and confirmed `openroad`'s full CTest suite (7631/7631) passes, where it previously segfaulted against `boost191` + `gcc16`.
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
This contribution involved substantial use of Claude Code (Claude Sonnet 5): investigation/bisection of the root cause, drafting the patch, and running the verification builds described above. I (gonsolo) reviewed the diff and the build results before submitting.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570254
base-commit: 1be17d311f01b23bfb59ae5a49c3e6e05f6e0fbf
