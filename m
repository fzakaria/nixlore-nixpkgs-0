From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] brave{,-origin}: fix libraries Chromium loads at runtime
Date: Sat, 03 Oct 2026 09:01:11 +0000
Message-ID: <569716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569716
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide the libraries that Brave and Brave Origin load by name but currently cannot find:

- `pciutils`: ANGLE otherwise reports zero PCI IDs, preventing VA-API from matching a DRM render node and leaving H.264 decoding on the CPU.
- `vulkan-loader`: replace the bundled loader and add the system loader to the runtime path. ANGLE uses the module-directory copy, while Chromium and Dawn also load `libvulkan.so.1` by name. This follows the existing Chrome, Edge and Vivaldi packaging and enables NixOS driver discovery.
- `speechd-minimal`: supply `libspeechd.so.2` for speech synthesis when the upstream `--enable-speech-dispatcher` flag is explicitly enabled.

Built both variants on x86_64-linux. On an RX 9070 XT, both report `1002:7550` instead of zero IDs and select `VaapiVideoDecoder` for H.264. With explicit Vulkan flags, WebGPU selects the RADV adapter instead of SwiftShader; the speech probe lists voices with speech-dispatcher enabled. The upstream feature flags are unchanged.

Remove the obsolete Vulkan driver-search environment override in a separate cleanup commit; the replacement loader already supplies that directory.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

AI-assisted investigation and review. Runtime testing covered both browser launchers and the GPU, video, WebGPU and speech probes described above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569716
base-commit: 7becc6c853febfe7685204f55f408b257148af29
