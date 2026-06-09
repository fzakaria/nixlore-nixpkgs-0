From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cups: Adopt package and modernize --replace usage
Date: Tue, 09 Jun 2026 02:51:32 +0000
Message-ID: <529745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529745
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
I wish to adopt Cups as it was unmaintained and it is necessary for not only my system but many others and want to help keep it that way. I updated the --replace flags with --replace-fail where the argument is required to finish the build and 1 instance of --replace-quiet where it attempts to replace lib systemd units but replace-fail as soon as it hit a unit not in scope. it failed the build and -quiet will do all of the ones in scope and skip over out of scope.

## Tests Completed
Ran `nix-build -A cups` Built successfully tested and had full functionality
Ran `nix-build -A cups.tests` locally, all passed:

/nix/store/94ga2f4h31x6j08q13bw0mnlcjfam147-vm-test-run-cups-pdf
/nix/store/nihplb2v3dzbi4da42jaysafljmysmlr-vm-test-run-printing
/nix/store/399n6zm4scxqvnsmazvm3pnd3j2k8p0g-vm-test-run-printing
/nix/store/fd836k6bl2dql4c3ynw161fraiwvpxsa-vm-test-run-printing
/nix/store/ddcddqrjlqjf01qcs12p4kx6p2k5vd0n-vm-test-run-printing

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529745
base-commit: 2f51ad37d9416828be4be7f48e7617b01cdf0641
