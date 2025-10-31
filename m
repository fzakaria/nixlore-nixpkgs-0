From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] libxlsxwriter: clean up and improve package
Date: Fri, 31 Oct 2025 14:29:31 +0000
Message-ID: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `finalAttrs` pattern,
- ~remove use of `with lib;`,~
- build using CMake,
- build shared library,
- split outputs,
- enable DTOA library for floating‐point formatting,
- use MD5 from OpenSSL,
- provide update script,
- add `pkg-config` pass‐through test, and
- remove unneeded `hardeningDisable`.

I am not sure if adding OpenSSL to the closure is worth any potential performance or security benefits, but I doubt that there is any system without it.

Building with CMake instead of plain GNU make makes installation more flexible, especially when splitting outputs.

I was not able to reproduce the test failure with `hardeningEnable = [ "fortify3" ]` and therefore I assume that the underlying issue has been resolved.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] ~[NixOS tests] in [nixos/tests]~.
  - [x] [Package tests] at `passthru.tests`.
  - [ ] ~Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality~.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/457259
base-commit: da01ed9a43d607e61d35a0c060fe376a3f83ed62
