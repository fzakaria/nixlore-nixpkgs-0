From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustPlatform.buildRustPackage: remove unused useFetchCargoVendor logic
Date: Sat, 24 Oct 2026 00:04:10 +0000
Message-ID: <578099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578099
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This logic has been in place for over a year. Remove it.

No-op from my local tests.

Slightly improves eval performance.

For ripgrep:
```
  metric             before      after  change
attrset
  lookups           123,115    123,110   -0.00%
list
  list elements     182,870    182,866   -0.00%
parser
  expressions       206,607    206,591   -0.01%
calls
  env elements      541,990    541,970   -0.00%
  envs made         298,643    298,628   -0.01%
  function calls    249,915    249,900   -0.01%
  symbols            48,541     48,540   -0.00%
  thunks avoided    457,152    457,133   -0.00%
  thunks made       618,686    618,681   -0.00%
  values made     1,492,291  1,492,286   -0.00%
memory
  envs              6.4 MiB    6.4 MiB   -0.00%
  lists             1.4 MiB    1.4 MiB   -0.00%
  symbols         518.5 KiB  518.5 KiB   -0.00%
  values           22.8 MiB   22.8 MiB   -0.00%
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578099
base-commit: 692afdc8a40af5972aa55dbbfbb273df6e63b199
