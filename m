From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 11:50:09 +0000
Message-ID: <495501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using nixos-rebuild-ng inside a shell on Linux, the temp directory will be very long, and cause `--target-host` commands to fail because SSH `ControlPath` gets too long.

This removes that, as if any path is longer than 60 bytes, it will default to use `/tmp` instead.

This also removes the argument to the package.nix, as it is no longer required.

Ensure parity with the old nixos-rebuild command:
https://github.com/NixOS/nixpkgs/blob/1267bb4920d0fc06ea916734c11b0bf004bbe17e/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L445-L450

The error in question looks like this:
```
ControlPath too long ('/tmp/nix-shell-1kqklgwvzyb463sasqq66q1dg1/build-top-5akhvh2zwhki2f96cbcyh1wlj3/nixos-rebuild.47i6dz8c/ssh-gerd.fricloud.dk' >= 108 bytes)
```
I've tested this patch on my own setup, and it fixed my issue.

Fixes #495484

(reopened because I targeted the wrong branch, and the other PR get mangled)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495501
base-commit: a3144c2eefd0bc759110e5cfdd3ca4e3a03ea579
