From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] amazon-ec2-utils: 2.2.0 -> 2.3.0
Date: Tue, 10 Nov 2026 09:32:46 +0000
Message-ID: <586018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586018
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #559320.

Changelog: https://github.com/amazonlinux/amazon-ec2-utils/compare/v2.2.0...v2.3.0

Upstream changes in 2.3.0:
- new `ebsnvme` tool (`id` and `stats` subcommands); `ebsnvme-id` is now a symlink to it and selects `id` mode from its name
- new udev rule `51-ec2-ena-ptp-device.rules` (`/dev/ptp_ena` symlink)
- `ec2-metadata` can query an arbitrary metadata path; this uses `sed`

Commits:
1. **`2.2.0 -> 2.3.0`**: installs `ebsnvme`, copies `ebsnvme-id` as the upstream symlink, and adds `gnused` to the `ec2-metadata` wrapper (needed by the new path option, which would otherwise fail when `sed` isn't on PATH).
2. **Remove unneeded runtime dependencies**: `ec2nvme-nsid` has used only bash built-ins since 2.2.0 and `ec2udev-vbd` only needs `grep`/`sed`, so the `coreutils` wrappers are dropped (no wrapper at all for `ec2nvme-nsid`).
3. **Modernize**: `__structuredAttrs`, udev rule substitutions moved to `postPatch`, simpler `installPhase` with the missing `runHook`s, `udevCheckHook` moved to `nativeInstallCheckInputs`. The only output change: `53-ec2-read-ahead-kb.rules` now calls `gawk` instead of its `awk` alias.

Testing: `ebsnvme --help` and `ebsnvme-id --help` (checks it runs in `id` mode) in `installCheckPhase`; `ec2udev-vbd` and `ec2nvme-nsid` run by hand with an empty environment (`env -i`). Not tested on an EC2 instance: `ec2-metadata` calls IMDS, and the NVMe tools need an EBS device.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Description and commits prepared with Claude Code (Claude Opus 5.5) under my supervision; I reviewed and tested everything.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/586018
base-commit: f638bd427a524b0b1ff74341f5926b3d07b3b795
