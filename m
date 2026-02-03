From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] xencelabs: init at 1.3.4-26
Date: Tue, 03 Feb 2026 01:31:18 +0000
Message-ID: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an initial commit for the Xencelabs drivers for Linux (x86-64), and my first time submitting a PR for a new package. It is using the Arch Linux tar.gz archive as a base, and at one point I had to reference some PKGBUILD files from the AUR to fix the device configs being missing (hence why I opted towards a custom startup script which copies the necessary files to "~/.local/share/xencelabs" if they don't already exist). I also happened to notice that config files were being copied when I attempted to install the .rpm package on a Fedora LiveUSB to see if it had the same issue with the missing devices in the menu like what happened in NixOS. I'm unsure if any further work will be necessary for the config modules, but from my testing, the package part of this commit is functional.

The Xencelabs drivers are necessary piece of software to get their devices like the Xencelabs Quick Keys functional, which currently isn't supported by software like OpenTabletDriver, hence this commit. Fortunately, there's no kernel modules or the sorts being done, it's just dependent on libusb, some udev rules, and some QT5 libraries.

I initially worked on this package on my own system dotfiles using a custom pkg to test things.

Homepage:
[https://www.xencelabs.com/us/support/download-drivers](https://www.xencelabs.com/us/support/download-drivers)

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/486455
base-commit: d3abcab866b1809d38567359308408e6f9253f01
