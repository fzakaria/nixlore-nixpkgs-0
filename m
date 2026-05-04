From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemtap-unwrapped: 5.4 -> 5.5, libsystemtap: 5.3 -> 5.5
Date: Mon, 04 May 2026 05:18:55 +0000
Message-ID: <516335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516335
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log: https://sourceware.org/git/?p=systemtap.git;a=shortlog;h=refs/tags/release-5.5
Changelog: https://sourceware.org/git/?p=systemtap.git;a=blob;f=NEWS;h=2e3ce452c8151e6e5bbfac400f7bf7bae74b57bb;hb=90b164cf106ef16f873ab58c8c6f653718bb6e17

Includes fixes for GCC 16 (#537781), among other things.

Also tested some of the big revdeps, they build fine.

## Things done

- Built on platform:
  - [x] x86_64-linux (`systemtap-unwrapped` and `libsystemtap` on staging, `linuxPackages.systemtap` with this change picked onto master)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`. (NixOS test in `linuxPackages.systemtap.tests` is [failing on master](https://hydra.nixos.org/build/327803519), and still fails when this change is picked onto master. I believe it's because our build doesn't pass the right Linux headers for https://sourceware.org/git/?p=systemtap.git;a=blob;f=runtime/linux/alloc.c;h=3de445f1fa3d1db5753df35c9ba624debc25d06d;hb=refs/tags/release-5.5#l478 to use the correct two-argument version.)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/516335
base-commit: 64dd52dbdcf915f5cb4554b9a64d69a63a847aaa
