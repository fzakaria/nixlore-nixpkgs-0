From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] csmapi: init at 3.1.0
Date: Sun, 04 Oct 2026 17:27:27 +0000
Message-ID: <570225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570225
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[CSM](https://github.com/ngageoint/csm) (Community Sensor Model) is the standard C++ API between sensor exploitation tools and sensor model plugins, used for both terrestrial and planetary imagery. It provides `libcsmapi`, which is needed by USGS ISIS3 and the usgscsm camera-model plugin.

Notes:
- Source is the canonical upstream `ngageoint/csm`. The `USGS-Astrogeology/csm` repository is an older fork.
- Upstream only ships per-platform Makefiles. The package uses the generic `Makefile` and passes the compiler and linker flags itself, because `Makefile.linux64` forces the pre-C++11 libstdc++ ABI (`-D_GLIBCXX_USE_CXX11_ABI=0`). Upstream's `install` target is used as is.
- Darwin is not an upstream-supported platform, but works with three small additions: the library is named `libcsmapi.dylib`, `fixDarwinDylibNames` sets its install name, and the `.so` symlinks the install target always creates are removed.
- `passthru.tests.link` builds a small program against the library (version, plugin list, WGS 84 ellipsoid, a correlation function).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570225
base-commit: 0dbfcc922094cd80dba295016b924c6ca0ab03a6
