From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] justbuild: 1.6.6 -> 1.6.7, fix cross-compilation
Date: Mon, 07 Dec 2026 13:48:54 +0000
Message-ID: <598771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598771
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/just-buildsystem/justbuild/blob/v1.6.7/CHANGELOG.md

`bin/bootstrap.py` compiles `just` in stages and runs each stage's result to build the next one. The build phase then runs the final `just` to build `just-mr`. This fails when the build platform cannot run host binaries, so `pkgsCross.aarch64-multiplatform.justbuild` currently cannot be built on `x86_64-linux`.

Since 1.6.7, `bootstrap.py` can use the `just` binary given in `EXISTING_JUST` instead of bootstrapping one (https://github.com/just-buildsystem/justbuild/pull/72). When the build platform cannot run host binaries, the package now uses the `just` from `buildPackages.justbuild`[^2] to build both `just` and `just-mr`. Native builds still bootstrap `just`.

[^2]: `gforth` package uses `buildPackages.gforth` in the same way.

Cross-compiling also needs these changes:

- Take `python3` and `pandoc` from `nativeBuildInputs`. `${python3}` and `${pandoc}` are built for the host platform.
- Move the libraries to `buildInputs`. `nativeBuildInputs` provides them for the build platform.
- Set `CC`, `CXX` and `AR` in the build configuration. By default, justbuild runs `cc`, `c++` and `ar`, but the cross toolchain only provides prefixed ones.
- Make the build rules call `$PKG_CONFIG`. They hardcode `pkg-config`, which is also prefixed when cross-compiling.
- Take `protoc` and `grpc_cpp_plugin` from `buildPackages`, because they run at build time. The protobuf and grpc libraries still come from `buildInputs`.

I also added `passthru.tests.cross`, enabled `strictDeps` & `__structuredAttrs`, and added myself as a co-maintainer.

### Testing

I built the native package, `passthru.tests.version` and `passthru.tests.cross` on `x86_64-linux`. Under `qemu-aarch64`, the aarch64 `just version` reports 1.6.7 and `just-mr --help` runs. The installed Python scripts from both the native and the aarch64 cross build also run.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598771
base-commit: 2610b126a83c34d9dfb49c2981860d1699d885ae
