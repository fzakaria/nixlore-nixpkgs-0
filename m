From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blizznux: init at 0.2.46
Date: Sun, 08 Nov 2026 23:39:19 +0000
Message-ID: <585181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585181
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [BlizzNux](https://github.com/BlizzNux/launcher), a Tauri app that installs Blizzard's Battle.net client and runs it through Proton, without Steam. I'm the project's NixOS maintainer.

Packaging notes:

- Built with plain `buildRustPackage` plus the `tauri/custom-protocol` feature. The UI is static, so `cargo tauri build` would only add a .deb, and this keeps upstream's `com.blizznux.launcher` desktop file and icon, which the app and its notifications use.
- Upstream downloads a umu-launcher zipapp at runtime, and on NixOS it can't start its Steam Runtime container. Since v0.2.45 (BlizzNux/launcher#62), upstream honors `BLIZZNUX_UMU` and detects NixOS Vulkan driver paths under `/run/opengl-driver{,-32}`, so the package needs no source patches — `preFixup` sets `--set-default BLIZZNUX_UMU` to nixpkgs' `umu-launcher` (1.4.4).
- Proton is still downloaded at runtime by `blizznux-run`, pinned with a checksum, the same as upstream does on every distro. `BLIZZNUX_PROTON` or the app's Labs setting can point it at a local Proton.
- `curl` and `xz` go on PATH, matching the upstream deb/rpm dependencies minus python3, which was only needed for the zipapp.

Draft until the `nixpkgs-review-gha` run on `0.2.46` is green.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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

AI disclosure: initial derivation written with Claude Code (claude-opus-5-5) and reviewed by GPT-6.1 Sol through OpenCode; updated to 0.2.46 (dropping upstreamed patches) with Gemini.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585181
base-commit: e3bbe22e26e7f9216e64ca07f8d582352a397db1
