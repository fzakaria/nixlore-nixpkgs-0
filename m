From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lighttpd: use Lua 5.5 for mod_magnet
Date: Mon, 05 Oct 2026 14:16:03 +0000
Message-ID: <570531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570531
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 when enableMagnet is enabled. Lighttpd 1.4.85 includes [5.5 build support](https://github.com/lighttpd/lighttpd1.4/blob/lighttpd-1.4.85/NEWS#L91) and [configure discovery](https://github.com/lighttpd/lighttpd1.4/blob/lighttpd-1.4.85/configure.ac#L1413). Magnet remains disabled by default. Administrator scripts may need changes when moving from Lua 5.1 to 5.5.

Related to #570322.

The enableMagnet=true variant built on x86_64-linux and passed upstream native tests, 232 Perl tests, and HTTP checks for generated content, a response header and a physical-path rewrite. The disabled variant is derivation-identical to the previous selection.

The full CI evaluator/comparison on x86_64-linux reports 0 rebuilds against base `41a5f2d024c835b961344e9251113613492170cf`. Other platforms were not included in the completed comparisons.

The zero count covers CI's exposed default variants, not the explicitly enabled magnet build.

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

PR description assisted by Codex (GPT-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570531
base-commit: 73cefcbd085b914bdd43e161f61573311eb1aacc
