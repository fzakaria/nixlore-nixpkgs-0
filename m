From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shellhub-agent: 0.25.1 -> 0.32.0
Date: Tue, 01 Dec 2026 16:59:53 +0000
Message-ID: <596180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596180
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update shellhub-agent from 0.25.1 to 0.32.0.

Changelog: https://github.com/shellhub-io/shellhub/releases/tag/v0.32.0
Diff: https://github.com/shellhub-io/shellhub/compare/v0.25.1...v0.32.0

Three new host mode exec tests run `/bin/true`, `touch`, `seq` and `sleep` from FHS paths, which the build sandbox does not have. `preCheck` points them to `coreutils`, so all tests run.

Changes that users can see:
- v0.31.0: the agent refuses a plain `http://` server address on a host that is not loopback, unless `SHELLHUB_ALLOW_INSECURE_SERVER=true` is set. This is the fix for a security issue (shellhub-io/shellhub#8014). The module default (`https://cloud.shellhub.io`) is not affected.
- v0.31.0: SFTP for accounts with a restricted shell (nologin, false, git-shell) needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS=true`.
- v0.27.0: `SHELLHUB_PAIRING_CODE` is removed. New namespaces do not accept enrollment by tenant ID; the device stays pending until someone accepts it.
- v0.27.2: Echo security fixes (GHSA-cxf3-9h37-7rr8, GHSA-9969-6676-49h5).

A second commit adds a NixOS 27.05 release-notes entry for the plain-HTTP and SFTP changes. The backport to release-26.11 must move this entry to `rl-2611.section.md`.

The environment variables that `nixos/modules/services/networking/shellhub-agent.nix` sets are unchanged in 0.32.0.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. The commit has an `Assisted-by:` trailer.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596180
base-commit: 3131737a03c5c4048161cd46a280d17d00db20dc
