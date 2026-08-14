From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rPackages.buildRPackage: remove unneeded deps
Date: Fri, 14 Aug 2026 16:30:38 +0000
Message-ID: <552702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552702
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting https://github.com/NixOS/nixpkgs/pull/552051

`gfortran` was originally added in https://github.com/NixOS/nixpkgs/pull/17183 seemingly because the library search paths compiled into R on darwin were incorrect.
I checked them now (on linux, but you can still download and read stuff for darwin), and the proper search paths are present.

I'm not 100% sure about `libiconv` and `gettext` The former was added in https://github.com/NixOS/nixpkgs/pull/212539 and the latter in https://github.com/NixOS/nixpkgs/pull/17183

`gettext` was moved out of being darwin only, but that was part of a treewide change that moved it out so it was probably not needed on linux anyways.

Regarding `libiconv` and `gettext`: their search paths are also present in the R package: `lib/R/bin/libtool` contains their search paths in `sys_lib_search_path`. So *maybe* it's fine to remove it from the builder.

I checked and `gettext` is part of `sys_lib_search_path` on linux, but `libiconv` is not.

In any case I think it's worth a shot checking out what break/doesn't break with this change.
I have not yet found any breakages.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552702
base-commit: 18a6b995b95fb62b4650e4965675f6a7fa2819d4
