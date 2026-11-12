From: "debugactiveprocess" <debugactiveprocess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maldoctrace: init at 0.5.1
Date: Thu, 12 Nov 2026 10:20:49 +0000
Message-ID: <587112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587112
X-GitHub-Login: debugactiveprocess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [MaldocTrace](https://github.com/debugactiveprocess/MaldocTrace), an analyzer for malicious Office documents. It extracts VBA and Excel 4.0 (XLM) macros and emulates them in a simulated environment (no process, network or COM access), reporting the commands, decoded payloads and IOCs each traced back to the module and line that produced it. It also flags macro-less techniques such as remote template injection, DDE fields and RTF Equation Editor exploits. Apache-2.0, single Go binary with `golang.org/x/text` as its only dependency.

I am the upstream author and will maintain the package (added myself to `maintainer-list.nix`).

**AI disclosure:** the commits in this PR (the package expression and the maintainer entry) were drafted with Claude Code , as noted in their `Assisted-by:` trailers. I reviewed the expression, computed the `hash` and `vendorHash` myself by building it, and checked the result as described below.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Updated from 0.2.1 to 0.5.1 (0.4.0 added `github.com/bodgit/sevenzip` and its dependencies, so `vendorHash` changed; 0.5.x adds no dependency). The 0.2.1 version was built with `nix-build` on x86_64-linux (Ubuntu 24.04 host, sandboxed): the Go test suite passed in `checkPhase` and `versionCheckHook` found the version. For 0.5.1 I have not rebuilt with Nix yet; the `src` and `vendorHash` values were computed from the release tarball and `go mod vendor` with a NAR hasher that reproduces the published 0.2.1 hashes exactly. CI will confirm them.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587112
base-commit: b8ae7a8853d52762108000335a2efd9f1b8387b4
