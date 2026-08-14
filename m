From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siyuan: 3.7.3 -> 3.8.0
Date: Fri, 14 Aug 2026 09:01:46 +0000
Message-ID: <552595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552595
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates SiYuan to the latest stable release, 3.8.0, which fixes the
publish-mode access-control and information-disclosure issues tracked in
#552150 (CVE-2026-72788, CVE-2026-72790, CVE-2026-72793, CVE-2026-72801,
CVE-2026-72807, and CVE-2026-72809). v3.7.4 was never released as a stable
tag (only alpha), so this jumps directly to 3.8.0.

Changelog: https://github.com/siyuan-note/siyuan/releases/tag/v3.8.0

Upstream changed pandoc handling in 3.8.0: the electron-builder `afterPack`
hook now requires a packaged `pandoc.zip`, and the kernel additionally needs
the `pandoc-resources` directory (docx template + lua color filter). The
package therefore no longer removes the whole `pandoc/` directory; instead
it rebuilds `pandoc-linux-{amd64,arm64}.zip` from the Nix `pandoc` binary
and keeps `pandoc-resources`, while the kernel continues to use the Nix
pandoc directly via `set-pandoc-path.patch`.

A few upstream Go tests are skipped via `checkFlags` because they fail in
the Nix sandbox (status-code expectation mismatch, system MIME table,
non-deterministic ordering) or are incompatible with our
`set-pandoc-path.patch`. All remaining Go tests run during the `siyuan.kernel`
build.

fixes #552150

Assisted-by: Zed coding agent / DeepSeek-V4-Pro

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Upstream Go test suite through the `siyuan.kernel` build.
  - [ ] [Package tests] at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552595
base-commit: ebfb964cfcf7af3b82b7b8d356a6bb9392b46bf3
