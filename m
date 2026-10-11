From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 615.71.09 -> 615.78.08
Date: Sun, 11 Oct 2026 17:23:48 +0000
Message-ID: <572894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572894
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed blocky corruption observed during gameplay in The Last of Us Part II: https://forums.developer.nvidia.com/t/610-release-feedback-discussion/371356/6
- Updated nvidia.ko to avoid an interaction problem with certain SELinux configurations when the system is suspended via systemd and NVreg_UseKernelSuspendNotifiers is enabled:
  - https://bugzilla.redhat.com/show_bug.cgi?id=2512142
- Added support for VK_NV_low_latency2 revision 3, to enable improving latency and stutter with vkd3d-proton, particularly when Frame Generation is enabled.
- Enabled the NVreg_UseKernelSuspendNotifiers=1 option by default.
- Fixed a failure that could occur when allocating GPU page tables larger than 2 GiB (INT_MAX).
- Fixed an issue where unvalidated VkHdrMetadataEXT values were forwarded to the Wayland color-management-v1 protocol, which could cause a crash.

Resolves #572275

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572894
base-commit: 2eeb5dbf99b8bcffaa7f524b567954f6294f05c3
