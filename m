From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk_6_0: fix build with enableExperimental
Date: Fri, 09 Oct 2026 16:41:16 +0000
Message-ID: <572178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572178
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2.54[^1], `ENABLE_EXPERIMENTAL_FEATURES` turns on `USE_VULKAN`, which requires zeux/volk (`vulkan-volk`):
```
       > -- Could NOT find volk (missing: volk_DIR)
       > CMake Error at Source/cmake/OptionsGTK.cmake:396 (message):
       >   Volk is required for USE_VULKAN
       > Call Stack (most recent call first):
       >   Source/cmake/WebKitCommon.cmake:329 (include)
       >   CMakeLists.txt:22 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
```
[^1]: https://commits.webkit.org/312679@main

The only consumer seems to be `dorion` which currently fails to build on both unstable & stable:
- https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.dorion.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/unstable/dorion.x86_64-linux

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572178
base-commit: dfd75e6dd73c7f8ca7afd80d783117251a79532d
