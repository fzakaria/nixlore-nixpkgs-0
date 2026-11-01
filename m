From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: always create the spirv2dxil output
Date: Sun, 01 Nov 2026 13:56:02 +0000
Message-ID: <581769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581769
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #581378

The `spirv2dxil` output is only populated when the `d3d12` gallium driver is built. If `galliumDrivers` is overridden without it, `moveToOutput` has nothing to move, the output is never created and the build fails with:
```
error: builder for '/nix/store/m6s5s6xnpwxd62jmz8prmn5gdndyq4b1-mesa-26.2.6.drv' failed to produce output path for output 'spirv2dxil' at "/nix/store/m6s5s6xnpwxd62jmz8prmn5gdndyq4b1-mesa-26.2.6.drv.chroot/root/nix/store/333n9lw59yg7nxlvgb0ifbm70m2h3xkg-mesa-26.2.6-spirv2dxil"
```
```
error: builder for '/nix/store/k9c88k9h0d4g76zc24qacdzi43lhv1f0-mesa-26.1.8.drv' failed to produce output path for output 'spirv2dxil' at "/nix/store/k9c88k9h0d4g76zc24qacdzi43lhv1f0-mesa-26.1.8.drv.chroot/root/nix/store/wzlj32mbin1f9cf4bpfrrsb4b61xqfjs-mesa-26.1.8-spirv2dxil"
```
Always create the output directory, like `$opencl` already effectively does via `mkdir -p`.

Tested on x86_64-linux:
- `mesa.override { galliumDrivers = [ "radeonsi" "llvmpipe" ]; vulkanDrivers = [ "amd" ]; }` builds
- `nix build .#mesa`
- `nix build .#mesa.tests.outDoesNotDependOnLLVM`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581769
base-commit: f1b8edf3598546af8ec2f191d583fd8987d5676d
