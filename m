From: "xDAN7" <xDAN7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vulkan-profiles: init at 1.4.357.0
Date: Sat, 15 Aug 2026 14:46:03 +0000
Message-ID: <553001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553001
X-GitHub-Login: xDAN7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Vulkan-Profiles] is the official [Khronos Group] toolset that helps developers build portable Vulkan applications using the [Vulkan Profiles mechanism]. Packaging it because I need it as a build dependency for my own Vulkan project, and it isn't in Nixpkgs yet.

This PR uses AI assistance (Claude Sonnet 5, Anthropic); commits have been marked with `Assisted-by:`, and written code has been manually reviewed, tested and understood before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
    - `meta.platforms` is restricted to Linux because `doCheck` and `passthru.tests.layer-loads` rely on Mesa's Lavapipe (`lvp`) software Vulkan driver, which only exists on Linux. Darwin's `mesa` only Vulkan driver is `kosmickrisp` (which is a Vulkan-on-Metal driver) and I have no Mac to verify the base build even compiles. Happy to widen this if someone can confirm.
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Package has no `./result/bin/`; tested instead via `vulkaninfo` that it is loading the built `VK_LAYER_KHRONOS_profiles` vulkan layer successfully on real hardware. Also automated this test as `passthru.tests.layer-loads` above on a software driver.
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

[Vulkan-Profiles]: https://github.com/KhronosGroup/Vulkan-Profiles/
[Khronos Group]: https://www.khronos.org/
[Vulkan Profiles mechanism]: https://docs.vulkan.org/guide/latest/vulkan_profiles.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553001
base-commit: 80eeb5eb14cc79d47e6ff290b0087a855766e6a9
