From: "ferguscollins" <ferguscollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libretro: add melonDS DS core
Date: Mon, 18 May 2026 01:51:39 +0000
Message-ID: <521417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521417
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `melonDS DS` core supersedes `melonDS` which is now deprecated, see below libretro docs for information on the new core:

<https://github.com/libretro/docs/blob/master/docs/library/melonds_ds.md>

## Things done

- Built on platform:
  - [x] x86_64-linux - failed build locally due to below git error
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. - failed build locally due to below git error
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. - n/a
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. - n/a
  - [ ] Module update: when the change is significant. - n/a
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

## Maintainers

@aanderse @thiagokokada

## Help needed

I am having trouble building with the command provided in the README. I am unsure what is incorrect in my implementation to cause the build to try and clone the incorrect URL, any help would be appreciated.
```sh
$ nix-build -A libretro.melonds-ds

.
.
.

Last 25 log lines:
       > Cloning into 'melonds-src'...
       > fatal: unable to access 'https://github.com/JesseTG/melonDS/': Could not resolve host: github.com
       > Cloning into 'melonds-src'...
       > fatal: unable to access 'https://github.com/JesseTG/melonDS/': Could not resolve host: github.com
       > Had to git clone more than once: 3 times.
       > CMake Error at melonds-subbuild/melonds-populate-prefix/tmp/melonds-populate-gitclone.cmake:50 (message):
       >   Failed to clone repository: 'https://github.com/JesseTG/melonDS'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521417
base-commit: bae31cb4b27c529d9e246853c77062f4ff3a68e8
