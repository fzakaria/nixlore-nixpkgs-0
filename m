From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cadical: don't leak build date or build host kernel version
Date: Wed, 18 Nov 2026 01:53:47 +0000
Message-ID: <589724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589724
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This script](https://github.com/arminbiere/cadical/blob/6b3d70b9ce00ecbce3f829bab76d185f0e92618c/scripts/make-build-header.sh) puts the kernel version (and for versions < 3.0.1, the build date) into a header file and those values get compiled into libcadical.a and the cadical and mobical binaries:
```sh
$ strings "$(nix-build '<nixpkgs>' -A cadical.lib --no-out-link)/lib/libcadical.a" | grep Linux
Tue Jan 1 00:00:00 UTC 1980 Linux localhost 6.18.59 x86_64

$ strings "$(nix-build '<nixpkgs>' -A cadical_2.lib --no-out-link)/lib/libcadical.a" | grep Linux
Sat Oct 31 22:49:32 UTC 2026 Linux localhost 6.18.59 x86_64
```
This makes the build not reproducible.

Adding `-DNBUILD` to `CXXFLAGS` stops this from happening.

Alternatively, we could
- grab [this commit](https://github.com/arminbiere/cadical/commit/b3ffa9268cae619c15383151b4a55edc7ebb127e) for versions < 3.0.1, and
- patch the script to fake a reproducible value for `uname -srmn`, or use [`deterministic-uname`](https://search.nixos.org/packages?query=deterministic-uname)

Just passing `-DNBUILD` seemed like less of a hassle (and is what Debian does fwiw)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589724
base-commit: d02fad7fb84188a42ec5f647ee494c0edbc302a9
