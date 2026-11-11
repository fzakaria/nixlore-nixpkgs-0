From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vllm: fix build
Date: Wed, 11 Nov 2026 22:49:00 +0000
Message-ID: <586953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
```
  --- stderr

  thread 'main' (5482) panicked at /build/vllm-0.33.0-vendor/source-registry-0/onig_sys-69.9.1/build.rs:255:17:
  Unable to find oniguruma in pkg-config, and RUSTONIG_SYSTEM_LIBONIG is set:
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/shl296qdmivhy3zsaxil2mk1ql06nn63-numactl-2.0.18-dev/lib/pkgconfig:/nix/store/rm0rvb03awsc448vj2sifkynqjpz158>

  The system library `oniguruma` required by crate `onig_sys` was not found.
  The file `oniguruma.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/shl296qdmivhy3zsaxil2mk1ql06nn63-numactl-2.0.18-dev/lib/pkgconfig
      - /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/pkgconfig
      - /nix/store/adiyhly3161q7q857959hzc905pi9zdc-python3.13-numpy-2.5.4/lib/pkgconfig
      - /nix/store/ynk88qy4gs747vpxx38v7nl5hlybr2cg-python3.13-pybind11-3.1.0/share/pkgconfig
      - /nix/store/sq0qyvhskpljc1wllm347s37802zakax-opencv-4.13.0/lib/pkgconfig
      - /nix/store/3j84rkndpbnwmzbs9i320j7xmsrdj810-grpc-1.84.1-dev/lib/pkgconfig
      - /nix/store/ms5kddgzpc7kqmca28qv91dbrsimfric-c-ares-1.34.9-dev/lib/pkgconfig
      - /nix/store/0568vzvyr29p485ayw7jm1ayq8907qdy-re2-2025-11-05-dev/lib/pkgconfig
      - /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/lib/pkgconfig
      - /nix/store/shcyzn15cszh8p782ji8vcmn0d26qs99-icu4c-78.3-dev/lib/pkgconfig
      - /nix/store/5q0g4w5b65dnrwr1adq72hzdq29yawsd-zlib-1.3.2-dev/share/pkgconfig

  HINT: you may need to install a package such as oniguruma, oniguruma-dev or oniguruma-devel.
```
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586953
base-commit: 84d01faabc0c53398f988284409f935add22258d
