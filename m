From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] k3s_1_34: init at 1.34.1+k3s1
Date: Mon, 13 Oct 2025 18:48:40 +0000
Message-ID: <451748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451748
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This version needs some patching to build properly. The main culprit is https://github.com/k3s-io/k3s/commit/e859002b69701b9b9a1bdcb3047d1620c2339b37 which adds `opencontainers/runc` to `go.mod` without k3s depending on it. I tried to mitigate this in https://github.com/k3s-io/k3s/commit/9a6f602c75e46a6bd49a7ddfe1a1b9d309e5a19b, but additionally we need to add an explicit `require opencontainers/runc` line to `go.mod` because the go tooling isn't able to resolve the dependency in the build sandbox otherwise.

Additionally, we need to add the `-e` flag to one `go list` command so that the `flannel-io/flannel` version can be resolved without errors. I'm not entirely sure why this is needed suddenly as nothing changed to flannel.

As a result, two patches are applied to the 1_34 build. The `-mod=readonly` patch needs to be adapted for the next release, maybe we can even get rid of it by upstreaming the `-e` flag as well. The other patch is a very Nix specific hack so I think we have it to carry it around for a while, at least as long as k3s pins modules without depending on them.

Additionally, the first commit sets `meta.mainProgram` for the k3s packages.

All tests pass locally (tested with `nix-build -A k3s_1_34.tests`).

Closes  https://github.com/NixOS/nixpkgs/issues/451272

@NixOS/k3s

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/451748
base-commit: b33afe218a19f2909fc39a42b167daa84c2b5191
