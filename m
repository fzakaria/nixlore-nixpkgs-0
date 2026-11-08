From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] draft: vscode: fix ripgrep path for newer versions
Date: Sun, 08 Nov 2026 22:23:58 +0000
Message-ID: <585147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585147
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry everyone! I'm still relatively new to contributing to nixpkgs, and I got some branches mixed up while working on [PR #580502](https://github.com/NixOS/nixpkgs/pull/580502). I also overlooked the upstream commit [08a2d5fff737](https://github.com/NixOS/nixpkgs/commit/08a2d5fff737305a13c39a47a49cf8590567220d). Sorry for the confusion!

I've tried to address this properly in this follow-up PR. It brings in the relevant changes from:

- [08a2d5fff737](https://github.com/NixOS/nixpkgs/commit/08a2d5fff737305a13c39a47a49cf8590567220d), which introduced support for `@vscode/ripgrep-universal`.
- [0c2094806c9e](https://github.com/NixOS/nixpkgs/commit/0c2094806c9e542f31785ef3569ab9e900e3ce9c), which fixed the macOS ripgrep path for VS Code >= 1.129.

**Testing:**

I reproduced the original build failure and verified that this change fixes it. I successfully built the package on `x86_64-linux` using:
```bash
NIXPKGS_ALLOW_UNFREE=1 nix build --impure \
  .#legacyPackages.x86_64-linux.vscode \
  -o result
```
I also rebased the change onto the latest `release-26.05` and repeated the build successfully.

Thanks for your patience, and sorry again for the branch confusion!

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585147
base-commit: 408d6710e0bcf8dec39b071352d2801dd21ca76d
