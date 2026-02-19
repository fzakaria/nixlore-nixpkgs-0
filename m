From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caido: split into caido-cli and caido-desktop
Date: Thu, 19 Feb 2026 17:35:02 +0000
Message-ID: <492185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492185
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate caido into 2 separate packages, caido-cli and caido-desktop.
As well as fixing an issue w/ MacOS version caido-desktop

---

This is a suggestion PR, since I consider that the caido-cli and caido-desktop packages should be separate since they are independent of one another.
We can either install caido-cli and use the browser or install the caido-desktop application (which comes with its CLI built-in) and use the Electron application.

https://github.com/user-attachments/assets/02157aee-4313-44a8-8041-2468003907ae

With this PR, the installation of Caido with the package called `caido`, we would rather either use `caido-cli` or `caido-desktop` (or both); it removes unnecessary stuff in the machine.

I would like to know the opinion of the actual maintainers: @octodi and @zeshi09

---

Furthermore, a friend of mine (who "owns a Mac") detected that with the desktop application there was an error and wasn't able to launch the application:
```
FATAL:electron_main_delegate_mac.mm(65)] Unable to find helper app
```
I hope that with this PR it works now. I'll request him to test this version and provide feedback later on.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/492185
base-commit: f2531c1077ade453cb185984c69679c7f0a7f268
