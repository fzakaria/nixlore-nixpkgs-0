From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] microsoft-edge, msedgedriver: refactor, add darwin support
Date: Mon, 21 Sep 2026 22:14:14 +0000
Message-ID: <565662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565662
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor `microsoft-edge` and `msedgedriver` to support Darwin.

The update script was also refactored to update all supported `microsoft-edge` platforms and `msedgedriver` together. For now, `msedgedriver` uses the Linux Edge version as its canonical version. If the driver versions diverge between platforms in the future, the updater can be adjusted to maintain separate versions synchronized with their respective `microsoft-edge` packages.

I also maintain `google-chrome`, so I wanted to bring the two packages closer together in terms of structure and maintenance. The `microsoft-edge` package had not received this kind of refactoring for some time, resulting in inconsistent maintenance patterns.

With this refactor, `google-chrome` and `microsoft-edge` now follow a much more similar structure for packaging and updates. This should make future maintenance and patches easier to apply consistently between the two packages.

It also makes it easier to investigate issues reported against the more widely used `google-chrome` package and check whether similar changes are relevant to `microsoft-edge`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/565662
base-commit: 57ea26b4c4b944ae4e2b573bf24ab49b1d6aecbd
