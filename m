From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] treewide: Bun vendoring hash unification
Date: Tue, 17 Nov 2026 13:04:04 +0000
Message-ID: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes Bun dependency vendoring platform-independent, allowing the affected packages to use a single fixed-output hash.
No user-facing functionality changes are intended.

It adds missing `--cpu="*" --os="*" --libc="*"` selectors to the vendoring install commands. Most changes add `--libc="*"` to account for the libc-based filtering of optional dependencies introduced in Bun 1.4.4.
[Bun release notes](https://bun.com/blog/bun-v1.4.4#linux-installs-skip-native-packages-built-for-the-other-libc)

The trade-off is potentially larger vendoring outputs because dependencies for otherwise unused platforms are included.

### Testing
For testing, I ran nixpkgs-review on x86_64-linux, aarch64-linux and aarch64-darwin to confirm everything builds.
I did not run tests to check the built package behavior.

### Package-specific changes
 - Bunny: disable lifecycle scripts and remove the optional `cpu-features` addon, allowing ssh2 to use its fallback without an unbuilt native addon.
 - MystMD: disable Bun's native dependency linker so esbuild retains its platform-selecting JavaScript launchers rather than linking to foreign binaries.

Related: #589360, #582675

Assisted-By: pi (gpt-6.1-sol)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589506
base-commit: 664cacb7143cb21302fc05d88045af15955e6ba3
