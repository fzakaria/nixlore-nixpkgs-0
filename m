From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cinny-desktop: use wrapper instead of symlink for bin on darwin
Date: Wed, 11 Feb 2026 09:10:41 +0000
Message-ID: <489364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489364
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cinny-desktop` on darwin has the following structure:
```
result
├── Applications
│   └── Cinny.app
│       └── Contents
│           ├── Info.plist
│           ├── MacOS
│           │   └── Cinny
│           └── Resources
│               └── icon.icns
└── bin
    └── cinny -> ../Applications/Cinny.app/Contents/MacOS/Cinny
```
When launched via `result/bin/cinny` (or `cinny` from `$PATH`), Cinny stores its data in: `~/Library/WebKit/cinny`.
When launched directly from the app bundle (i.e. `result/Applications/Cinny.app/Contents/MacOS/Cinny`), it instead stores data in `~/Library/WebKit/in.cinny.app`.

This PR fixes the inconsistency by replacing `bin/cinny` from a symlink with a binary wrapper that `exec` the binary inside the bundle.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489364
base-commit: f3a9be3b7df55d1c23ae62a5a0d19015fdd92fd0
