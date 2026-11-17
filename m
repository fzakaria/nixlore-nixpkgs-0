From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-26.05] vscode: 1.119.0 -> 1.146.0
Date: Tue, 17 Nov 2026 15:03:33 +0000
Message-ID: <589550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589550
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport Visual Studio Code 1.146.0 to release-26.05, (updating the package from 1.119.0).

This backport should now include all relevant changes that are needed to run newer VS Code releases:
- [41af54d9b214](https://github.com/NixOS/nixpkgs/commit/41af54d9b2140f9c460b0d0fc58e901e7b8ceca9): Enable strictDeps and __structuredAttrs.
- [4763c6931af6](https://github.com/NixOS/nixpkgs/commit/4763c6931af6a9cdfd0d78089a7497a5fd2d340d): Add PulseAudio runtime dependency.
- [0f47f225fcd9](https://github.com/NixOS/nixpkgs/commit/0f47f225fcd9f297be65436afbf94efdfeb60ab9): Fix Tree-Sitter WASM loading.
- [7ac19a64ea46](https://github.com/NixOS/nixpkgs/commit/7ac19a64ea46a00132518dd78ffe2c22d9f6899b): Preserve permissions of unpacked ASAR files.
- [0c2094806c9e](https://github.com/NixOS/nixpkgs/commit/0c2094806c9e542f31785ef3569ab9e900e3ce9c): Fix macOS ripgrep paths for newer VS Code versions.
- [d1d7a14e5808](https://github.com/NixOS/nixpkgs/commit/d1d7a14e58080de93080642a86a8fa2f8f9e831d): Fix vsce-sign integrity checks.

The version update is based on (https://github.com/NixOS/nixpkgs/commit/34385279204a6f3f0cc3f435de27854f2851abee), adapted to update the older release-26.05 version directly.

I deliberately not include the the removal of x86_64-darwin support (on unstable), since the official VS Code Intel macOS archive (provided by Microsoft) remains available.
> Also that would be a breaking change.

Please review this PR carefully because I was not personally involved in these commits mentioned above.

But it seems to work on my machine ;)

~~I also added myself to the [maintainer-list](https://github.com/Max-42/nixpkgs/commit/7be28a5a17e966f0ba4d175bf377da07127e9680)
and the [VS Code package maintainers](https://github.com/Max-42/nixpkgs/blob/2d243fd2bae247bbb942db0c8fcb2914c9c2fb07/pkgs/applications/editors/vscode/vscode.nix#L122)~~

Upstream release notes: https://code.visualstudio.com/updates/v1_146

Note: VS Code 1.146 deprecates the Local harness, with planned removal planned for February 2027. Please see the official release notes for details.

Edit: The commits to add me as a maintainer are now in a separate PR: https://github.com/NixOS/nixpkgs/pull/589559

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of binary files in `./results/vscode-x86_64-linux/bin/code `. (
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589550
base-commit: a09b39d9562b1606d573fc2800164f5d42ad5631
