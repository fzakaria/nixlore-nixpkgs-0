From: "kozm9000" <kozm9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscode-extensions.docker.docker: init at 0.17.0
Date: Wed, 01 Oct 2025 23:50:35 +0000
Message-ID: <447852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447852
X-GitHub-Login: kozm9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New [official](https://www.docker.com/blog/docker-dx-extension-for-vs-code/) Docker extension.
When downloaded via `pkgs.vscode-utils.extensionsFromVscodeMarketplace` without specifying `arch` defaults to `aarch64-linux`  ( `?targetPlatform=` in `mktplcExtRefToFetchArgs.nix` is empty ).  This determines which version of [Docker Language Server](https://github.com/docker/docker-language-server) binary is bundled with the extension. Without it, the extension does not work properly. See https://github.com/docker/vscode-extension/issues/110#issuecomment-3350215471
## Things done
Since I only have `x86_64-linux`, I could not test it for other platforms within VSCode. However, when built with `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'` for each platform ( specifying sha256 and arch manually ), build succeeds without errors and correct binary is stored in `/nix/store/hash-vscode-extension-docker-docker-0.17.0/share/vscode/extensions/docker.docker/bin/`
`docker-language-server-linux-amd64`
`docker-language-server-linux-arm64`
`docker-language-server-darwin-amd64`
`docker-language-server-darwin-arm64`

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447852
base-commit: 02071814abd873bc55202fe0fd3d8de89225050a
