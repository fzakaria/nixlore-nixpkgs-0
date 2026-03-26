From: "tdortman" <tdortman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.nsight_systems: support flattened directory structure
Date: Thu, 26 Mar 2026 22:02:06 +0000
Message-ID: <503867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503867
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #503856.

Newer versions of Nsight Systems don't have the same directory structure that requires patching to get everything to the top-level, a simple version check seems to do the job.

Here's the directory structure of the `2025.1.3.140` archive
```
nsight_systems-linux-x86_64-2025.1.3.140-archive
├── bin
│   ├── nsight-sys
│   ├── nsys
│   └── nsys-ui
├── LICENSE
└── nsight-systems
    └── 2025.1.3
        ├── bin
        ├── docs
        ├── host-linux-x64
        └── target-linux-x64
```
and here is the one from `2025.5.2.266` for comparison
```
nsight_systems-linux-x86_64-2025.5.2.266-archive
├── bin
├── documentation
├── host-linux-x64
├── LICENSE
└── target-linux-x64
```
## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503867
base-commit: 1844e9146432fa98ed55bfa9063084df36e0adff
