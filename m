From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: prefer caller ripgrep
Date: Tue, 13 Oct 2026 16:11:43 +0000
Message-ID: <573642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573642
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCode already searches PATH for ripgrep before using its fallback. Append the packaged ripgrep to PATH so the Nix wrapper honors that behavior. Keep Darwin's sysctl prefix unchanged.

[Upstream lookup](https://github.com/anomalyco/opencode/blob/v1.19.0/packages/core/src/ripgrep/binary.ts#L90-L105).

GHA-backed nixpkgs-review passed on x86_64-linux, aarch64-linux, and aarch64-darwin for commit a484efa6fe73. Native Darwin file-listing and search checks passed with both a caller-provided ripgrep and the packaged fallback. Choosing a caller executable can change runtime behavior.

AI assistance: Codex (GPT-6).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573642
base-commit: df4c47d1f90349efe2c30b8391ffd652cfb788ee
