From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add more Limine Nix options
Date: Fri, 24 Oct 2025 10:02:03 +0000
Message-ID: <455188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455188
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options:

- `boot.loader.limine.enableDefaultSpecialisation` defaults to `true`
  When disabled, and specialisations are present (per-generation), only those specialisations are listed.
- `boot.loader.limine.groupSpecialisations` defaults to `false`
  Groups any specialisations under a submenu, as long as the above option is enabled.
- `boot.loader.limine.createUnnecessarySubmenus` defaults to `true`
  When disabled, and on a single-profile system, the profile submenu is excluded. Also, if there is only one generation built, the generation submenu is excluded. \

Visual examples
## `boot.loader.limine.groupSpecialisations`:

The old behavior is replicated with `false`.

#### without:

Specialisations are listed alongside the default one. This may be troublesome with large numbers of specialisations.
```
⏷ Generation 100
├ Default
├ Specialisation 1
└ Specialisation 2
⏵ Generation 99
```
#### with:

All specialisations are grouped under a special submenu.
```
⏷ Generation 100
├ Default
└ ⏷ Specialisations
  ├ Specialisation 1
  └ Specialisation 2
⏵ Generation 99
```
## `boot.loader.limine.createUnnecessarySubmenus`:

The old behavior is replicated with `true`.

### Example 1

Since there is only one profile, it doesn't really need to be shown.

#### with:

'`NixOS Default Profile`' is present, a submenu wrapping everything else. Seems a little unnecessary.
```
⏷ NixOS Default Profile
├ ⏷ Generation 100
│ ├ Default
│ ├ Specialisation 1
│ └ Specialisation 2
└ ⏵ Generation 99
```
#### without:

'`NixOS Default Profile`' submenu is stripped away, as there's only one profile anyway.
```
⏷ Generation 100
├ Default
├ Specialisation 1
└ Specialisation 2
⏵ Generation 99
```
### Example 2

Since there is only one generation, it doesn't really need to be shown.

#### with:
```
⏷ NixOS Default Profile
└ ⏷ Generation 100
  ├ Default
  ├ Specialisation 1
  └ Specialisation 2
```
#### without:
```
Default
Specialisation 1
Specialisation 2
```
Those default values ensure backward-compatibility.

Python variable name change:

- '`special`' -> '`expanded`': Changed for clarity, matching the terminology used by [Limine documentation.](https://github.com/limine-bootloader/limine/blob/v10.x/CONFIG.md#menu-entries-and-sub-entries)

_I'm still new to this process, so assistance is appreciated._

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/455188
base-commit: c2ff1ea497e2c1104759b9c98a516810d95ec214
