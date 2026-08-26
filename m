From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] packages-info: index packages' desktop entries
Date: Wed, 26 Aug 2026 21:48:53 +0000
Message-ID: <556838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556838
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To facilitate package search front-ends, expose info on packages' desktop entries through `packages.json`:

- expose `makeDesktopItem`'s metadata by `passthru`
- add a `desktopEntries` field in `pkgs/top-level/packages-info.nix`'s generated `packages.json`

Note that this so far exposes info just on the desktop entries available at eval time, rather than at builds (as `packages-info.nix` is limited to the sandbox). Info on desktop entries from derivations can make for a potential [follow-up](https://github.com/NixOS/nixpkgs/commit/c290edc0a5fa9e2236bdcc34dec7752e6c31e8f3), or may be deferred to potential [downstream consumers](https://github.com/NixOS/nixos-search/pull/1547/changes#diff-544da4704739bc57d1b1243fff778ec5bc5056182d03a6752f01e66fdd3cee8d).

Assisted-by: Claude Code:claude-opus-5

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556838
base-commit: 836fa6d6ea9eab411803557500cb9ab88bfb9cc1
