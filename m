From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Mon, 19 Oct 2026 03:42:55 +0000
Message-ID: <575835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this changeset, the update script replaces version and hash
strings, but it cannot change the structure of a plugin's `zipHash`. In
pull request #572162, part of the problem is addressed by requiring the
archive type to match the type already used by the package. However, if
Grafana stops publishing that archive, updates fail until the package
definition is manually changed. Failures in unattended updates have
previously left plugins stuck on old versions for years. Ryan does not
open a PR for an update that fails to build, so these failures do not
produce an update PR that would draw attention to the problem.

Instead, generate each plugin's version and a complete table of archive
hashes and URLs in a per-plugin `sources.toml`, imported by
`default.nix`. Keep upstream package keys and record every archive
returned by the API, including `any` and platforms not currently
supported by Grafana in Nixpkgs. This separates generated metadata from
handwritten configuration and lets updates follow changes in archive
availability without manual changes to the package definition.

Keep archive-selection policy in `grafanaPlugin`. Use the host
platform's Go OS and architecture to select a platform-specific archive,
preferring its smaller download over the combined `any` archive. Fall
back to `any` when no specific archive exists, and fail when neither is
available.

Notes:
- This migration preserves existing plugin versions and hashes while
  recording additional archives for those versions. Ryan can handle
  version updates after this merges.
- If the version does not change but the hashes do, Ryan rejects the
  resulting update. Hash-only updates remain supported by the script,
  but must be submitted manually.

Assisted-by: Amp (GPT-6 Astra xhigh, Fable 5.1 xhigh, GPT-5.6 Sol, GLM-5.3)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575835
base-commit: 87996c5bd0e782e44f804a1989705250184bd317
