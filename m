From: "labellson" <labellson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darkman: 2.0.1 -> 2.2.0
Date: Fri, 19 Dec 2025 11:04:39 +0000
Message-ID: <472351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472351
X-GitHub-Login: labellson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Darkman changelog](https://gitlab.com/WhyNotHugo/darkman/-/blob/main/CHANGELOG.md)

## 2.1.0

- Introduce a new socket-based API, which listens on
  `$XDG_RUNTIME_DIR/darkman/control.sock`.
- The custom D-Bus API is now deprecated. It will be removed in a future
  release.
- Functions in `libdarkman` are deprecated. See their documentation for details.
- Implement a new `darkman watch` to print mode changes as they occur.
- Added a new `--verbose` flag to all commands. This only defaults to true for
  the `daemon` command.
- Fix bogus logging of all settings namespaces as unknown.

## 2.2.0

- Document `--ready-fd` and show a clearer placeholder in usage output.
- Run scripts concurrently.
- Fix logging of configuration values during start-up.
- Configuration errors are now fatal — darkman will now refuse to start if the
  configuration file or any of the `DARKMAN_` environment variables are invalid.
- Implement unified for scripts. Such scripts should be placed in
  `$XDG_DATA_DIRS/darkman/` and take the new mode as an argument, allowing for a
  single script to handle both modes. Compatibility with the legacy format is
  retained for now, but shall be dropped in v3.0.0.
- Include an user init script for OpenRC.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472351
base-commit: 007e6ccf11c5526e62b534f7360336b9b3b86e20
