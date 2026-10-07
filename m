From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ipe: fix build with GCC 16, use Lua 5.5
Date: Wed, 07 Oct 2026 15:17:58 +0000
Message-ID: <571362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571362
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipe 7.2.30 currently fails to build with GCC 16 (`uint16_t` undeclared in `ipebase.h`). Upstream's one-line include fix ([7fd48c1](https://github.com/otfried/ipe/commit/7fd48c1b27a5bdaf773e12fe39ae444467007342)) doesn't apply to 7.2.30 as-is, so the first commit fetches Debian's identical backport ([salsa](https://salsa.debian.org/science-team/ipe/-/commit/e6dc9db1e2d889e86bfa21a95775e778f82ae802)).

The second commit moves ipe from the generic Lua 5.2 input (below upstream's documented 5.3 minimum) to Lua 5.5. The C++ bindings already compile against 5.5, but `lua/main.lua` and `scripts/update-styles.lua` reassign for-loop variables, which 5.5 makes read-only, so the GUI aborted at startup. A vendored patch makes the same change upstream made to `main.lua` for 7.3.1 ([4c4f13d](https://github.com/otfried/ipe/commit/4c4f13ddd70f4c1d56470a455df596b9c59ae8fd)) and applies it to `update-styles.lua`, which upstream hasn't fixed yet.

Related to #570322.

Built on x86_64-linux at both commits. All 23 installed Lua files pass `luac -p` under 5.5, `ipescript` ran a probe using the ipe bindings, the GUI started offscreen with `IPELETPATH`/`IPESTYLES` set and no Lua errors, and `ipescript update-styles` updated a copy of the bundled `ipe_logo.ipe`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

PR description assisted by Claude Code (Claude Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571362
base-commit: 4c41b2cbe7932c8c9eaea891a17e6bba35897b1c
