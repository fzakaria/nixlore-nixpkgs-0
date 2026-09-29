From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] connectiq-sdk: init at 9.2.0
Date: Tue, 29 Sep 2026 20:38:02 +0000
Message-ID: <568374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568374
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/), the toolchain for building apps, watch faces and data fields for Garmin wearables in Monkey C.

This packages the SDK's command-line tools (`monkeyc`, `monkeydoc`, `barrelbuild`, `barreltest`, `mdd`, `monkeydo`, `monkeym`, `monkeygraph`, `era`). They are wrapped to use the nixpkgs JRE. The full SDK tree is installed to `share/connectiq-sdk`, so editor tooling can use it as the SDK root.

Not included:
- **The simulator and `monkeymotion`**: both link against `webkit2gtk-4.0` and `libsoup-2.4`, which have been removed from nixpkgs.
- **The Connect IQ SDK Manager**: it has the same webkit dependency, and it is only distributed from an unversioned URL.

Device definitions still have to be downloaded with the SDK Manager into `~/.Garmin/ConnectIQ/Devices` (this requires a Garmin account) before `monkeyc -d <device>` can build anything.

`passthru.updateScript` reads Garmin's `sdks.json` release index. It picks the latest Linux archive, updates the build suffix in the archive name, and then runs `update-source-version`.

I found no existing package or open PR for Connect IQ in nixpkgs.

This PR was prepared with Claude Code (Claude Opus 5.5). I reviewed the package and tested the build and binaries locally.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568374
base-commit: f11be3deb379e135ad009ced489b82a2527c2fec
