From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk_6_0: fix experimental build with vulkan
Date: Thu, 22 Oct 2026 14:02:35 +0000
Message-ID: <577394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577394
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across a broken build while trying out dorian. The webkitgtk experimental build turns on vulkan by default and needs vulkan-volk, so I added it. I also moved vulkan-headers to propagatedBuildInputs of vulkan-volk because these are included by the vulkan-volk header file and as such are needed in all packages that have vulkan-volk as a dependency.
Tested by running dorian, and everything works as expected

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577394
base-commit: 40bfa3449625318cf4c0ab2655e44843acd736d1
