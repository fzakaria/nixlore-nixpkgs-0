From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] luaPackages.cqueues: 20200726.52-0 -> 20261006.52-0
Date: Tue, 06 Oct 2026 21:38:31 +0000
Message-ID: <571065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571065
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cqueues 20261006 is the first release since 2020 and fixes compilation with Lua 5.5 ([release notes](https://github.com/wahern/cqueues/releases/tag/rel-20261006), [changes](https://github.com/wahern/cqueues/compare/rel-20200726...rel-20261006)). The first commit relaxes pinnacle's Lua client API rockspec, which pinned `cqueues ~> 20200726` and so rejected the new release. The second regenerates cqueues with `luarocks-packages-updater`, and the third widens the Lua range our override writes into the rockspec and drops the 5.5 broken marker.

Related to #570322.

Built on x86_64-linux. An event loop with timed coroutines runs on Lua 5.1, 5.4, 5.5 and LuaJIT, and a socket-pair round trip passes on Lua 5.4 and 5.5. pinnacle's Lua API modules load against the new cqueues.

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

PR description assisted by Claude (Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571065
base-commit: 41b1a256f8be2a17539c3ffe8c9191d0a611b70d
