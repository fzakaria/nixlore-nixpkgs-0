From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs-lint: parse meta.maintainers list of attrsets
Date: Thu, 13 Aug 2026 11:14:24 +0000
Message-ID: <552249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552249
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on nix internal xml parsing.
`nix-env --query --meta --xml` returned a bogus value before https://github.com/NixOS/nix/pull/16299

If you used nixpkgs-lint before nix pr https://github.com/NixOS/nix/pull/16299, maintainers were always considered missing.
```bash
$ ./maintainers/scripts/nixpkgs-lint.pl -p firefox -f . 2> >(grep -v "evaluation warning") | grep maintainer
firefox: Lacks a maintainer
firefox-esr: Lacks a maintainer
firefox-esr-153: Lacks a maintainer
firefox-mobile: Lacks a maintainer
Number of missing maintainers: 4
```
It was due to `nix-env --xml --meta` parsing incorrectly `meta.maintainers`.

With the new code in nix, the perl script got outdated.
It now works and parses maintainers correctly:
```bash
$ PATH="$HOME/nix/fix-nix-env-xml-serialize-meta-attribute/build/src/nix:$PATH" \
./maintainers/scripts/nixpkgs-lint.pl -p firefox -f . 2> >(grep -v "warning") | grep maintainer
Number of missing maintainers: 0
```## Checklist
- [ ] Waiting for upstream PR https://github.com/NixOS/nix/pull/16299 to get merged.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552249
base-commit: 622d126003582ad4f49dae143ad35bd184a0ca04
