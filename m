From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] container: 1.5.0 -> 1.6.1
Date: Sat, 31 Oct 2026 19:06:06 +0000
Message-ID: <581500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581500
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `container` from 1.5.0 to 1.6.1.

Changelogs: [1.6.0](https://github.com/apple/container/releases/tag/1.6.0), [1.6.1](https://github.com/apple/container/releases/tag/1.6.1)

1.6.0 changed the plugin layout: the `k8s` plugin is now `cluster`, and new `build` and `builder` plugins were added. Their SwiftPM executables (`container-build`, `container-builder`) are installed under a different name (`plugins/build/bin/build`, `plugins/builder/bin/builder`), so the `plugins` attrset now maps each plugin directory to its executable and source directory, matching upstream's `make install`. The resulting `libexec/container/plugins` tree is file-for-file identical to the one in Apple's signed `container-1.6.1-installer-signed.pkg`.

Known limitation, unchanged by this update: `container registry login` followed by `container image push` to an authenticated registry hangs with this package. The credentials are stored in the keychain by the `container` binary and read by the `container-core-images` plugin running under launchd. With ad-hoc signatures (no Team ID) macOS requires an authorization prompt for that cross-binary read, which a background service cannot show. Apple's signed builds share a Team ID and are not affected. Anonymous registries work.

AI disclosure: this change was prepared with Claude Code (hash updates, plugin layout comparison, build and testing). I reviewed the diff and the test results before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing: `nix-build -A container` on aarch64-darwin, `versionCheckHook` passes (1.6.1). With the built package, `container system start` runs all services, and `container image push` reaches the registry: an authenticated registry without stored credentials answers with a clean 401; with credentials stored it hits the keychain limitation described above. Pushing to an anonymous registry was tested with the previous nixpkgs build (1.1.0), not with this one.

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

https://claude.ai/code/session_01LvES99oxPBo49Jy9Zi2mXu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581500
base-commit: 362ea659da6dbb303e102f3bec6f19d304f0f626
