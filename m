From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Update/octave packages
Date: Mon, 02 Mar 2026 21:56:53 +0000
Message-ID: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
I have updated
- octavePackages.quaternion 2.4.1 -> 2.4.2
- octavePackages.netcdf 1.0.18 -> 1.0.19
- octavePackages.miscellaneous 1.3.1 -> 1.3.2
- octavePackages.instrument-control 0.9.5 -> 0.10.0
- octavePackages.image-acquisition 0.3.0 -> 0.3.3
- octavePackages.geometry unstable-2021-07-07 -> 4.1.0
- octavePackages.general 2.1.3 -> 2.1.4
- octavePackages.dicom 0.6.1 -> 0.7.1
- octavePackages.octproj 3.0.2 -> 3.1.0
- octavePackages.ocl 1.2.3 -> 1.2.4
- octavePackages.signal 1.4.6 -> 1.4.7
- octavePackages.queueing 1.2.7 -> 1.2.8
- octavePackages.sockets 1.4.1 -> 1.5.0
- octavePackages.zeromq 1.5.5 -> 1.5.7
- octavePackages.arduino 0.10.0 -> 0.12.3

I have run the `fetchFromGitHub` with
```
nix-shell -p nix-update --run "nix-update -u octavePackages.octproj"
```
I have tested the packages with
```
nix shell --impure --expr  'with import ./. {}; octave.withPackages (p: with p;[ zeromq arduino sockets signal queueing quaternion octproj ocl netcdf miscellaneous instrument-control image-acquisition geometry general dicom])' --command octave --eval "pkg list"
```
There where two packages I could not update
- octavePackages.windows
- octavePackages.audio [495990](https://github.com/NixOS/nixpkgs/issues/495990)

I have not yet tested with octave-11.1.0.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495985
base-commit: 45285cadbc9a959ea2d440192c5d9db9d97ce7a0
