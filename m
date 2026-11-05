From: "Jhyan-Adam" <Jhyan-Adam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ms-toolsai.jupyter: fix wrong-arch VSIX breaking native zeromq on x86_64-linux
Date: Thu, 05 Nov 2026 00:00:40 +0000
Message-ID: <583387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583387
X-GitHub-Login: Jhyan-Adam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension's nixpkgs packaging fetches its VSIX without specifying a
target platform. For `ms-toolsai.jupyter`, that untargeted marketplace URL
resolves to the linux-arm64 asset rather than linux-x64, which leaves the
bundled zeromq native addon unloadable on x86_64-linux — VS Code's Jupyter
extension silently falls back to a degraded local-server/WebSocket
connection instead of talking to the kernel directly.

This fixes it by mirroring the existing per-platform `arch` handling other
multi-platform extensions already use (e.g. `ms-vscode.cpptools`): fetch
the linux-x64-targeted asset on that platform, and fix up the bundled
native addon's RPATH via `autoPatchelfHook`, since it's a foreign prebuilt
binary with none of its own.

Scoped to x86_64-linux only, which is what this was verified against;
other platforms keep their existing (untargeted) asset unchanged.

---
This PR description was drafted with assistance from Claude Code (Claude Sonnet 5), disclosed separately per the commit trailer as required by the [automation/AI policy].

The diagnosis and proposed fix were interrogated, with the underlying problem and the mechanism of the fix both confirmed to be understood before submission. The diff was reviewed directly, resulting in one unnecessary comment being removed prior to submission. The change was independently rebuilt and run, confirming the package builds, the native module loads, and a socket opens and closes successfully.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583387
base-commit: d9954969835dd9efb1b3460bf2b7e56975a372d6
