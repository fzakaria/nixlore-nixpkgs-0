From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 11:17:38 +0000
Message-ID: <487595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linphone is an app, that is difficult to build from source, since it is using many submodules and can have issues like this one:
https://github.com/NixOS/nixpkgs/issues/470112

Because I needed it to work and have a newer version that the current linphone package is in the nixpkgs I used the official AppImage version from linphone for the past half year.

That worked pretty well, so I wanted to add this package to the nixpkgs as well, so other users have an alternative path if they encounter issues with the one build from source.

If it is prefered to not have it as the AppImage version as well, please let me know.

@jluttine @Naxdy

PS: The reason I renamed even the desktop file to linphone-bin is because after launching linphone it creates a linphone.desktop file in the user home dir, with the wrong paths. Have not found a way to disable or prevent that so far.
Having the desktop file with a different name allows the app to be launched, even with the wrong .desktop file written by the app itself on launch.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/487595
base-commit: 6c815af27961e6000070212d7304b9258ab130c4
