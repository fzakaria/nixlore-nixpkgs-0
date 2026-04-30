From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-test-driver: Make a library
Date: Thu, 30 Apr 2026 15:23:39 +0000
Message-ID: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR:
- exposes the `nixos-test-driver` as a library -- I'm not so sure on the override/packaging logic here...
- allows fully overriding the `pythonTestDriver` package by removing the `readOnly = true` that was introduced in https://github.com/NixOS/nixpkgs/pull/503686
  - See [the discussion](https://github.com/NixOS/nixpkgs/pull/503686#pullrequestreview-4013835595) in that PR for additional context on why that option was made read-only.

In my case I want to fully replace the driver downstream--not just patch it. This is possible by creating a new package which exposes the [nixos-test-driver and generate-driver-symbols](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/src/pyproject.toml#L10-L11) bins. This workflow also benefits significantly from https://github.com/NixOS/nixpkgs/pull/510385.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515095
base-commit: e728a95a4a7a66a3465de6f05eea48a40a9999df
