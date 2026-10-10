From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mympd: use Lua 5.5
Date: Sat, 10 Oct 2026 14:23:15 +0000
Message-ID: <572508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572508
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move myMPD's build-time bytecode compiler and embedded runtime to Lua 5.5. Keep the package pinned to 26.0.0 and backport the [merged upstream dump callback fix](https://github.com/jcorporation/myMPD/pull/1573) with `fetchpatch2`, since it is not included in a release yet. The fix handles Lua 5.5's empty final callback without passing NULL to `memcpy` when caching script bytecode.

Related to #570322. Custom interpreter overrides now use `lua5_5` instead of `lua5_4`. User scripts must account for the [Lua 5.5 incompatibilities](https://www.lua.org/manual/5.5/manual.html#8), including read-only for-loop variables and the removal of the `__lt` fallback for `__le`.

Built on x86_64-linux and verified saved-script execution, cached-bytecode reuse, and syntax/runtime error handling with Lua 5.5.

## Things done

- Built on platform:
  - [x] x86_64-linux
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

PR description assisted by Codex (GPT-6.1-Sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572508
base-commit: 6eed0e8d420d76dd1c6f4bbfad4e5aa12515bfb6
