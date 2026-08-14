From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aks-mcp-server: fix darwin tests
Date: Fri, 14 Aug 2026 14:00:15 +0000
Message-ID: <552659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552659
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the `aks-mcp-server` test suite on Darwin by adding the existing
  `withoutebpf` build tag to `GOFLAGS` during `checkPhase`.

  The package already uses this tag for its primary build. However,
  `TestRemovedHTTPFlagsAreRejected` invokes a nested `go build` that does
  not inherit the package’s `tags` setting. Without the tag, the nested
  build includes unsupported eBPF code and fails because
  `unix.CLOCK_BOOTTIME` is unavailable on Darwin.

  The focused package build and complete Go check phase passed on
  `aarch64-darwin` after this change.

  Related changes:

  1. [Nixpkgs pull request 551608] updated `aks-mcp-server` to version
     0.0.20.
  2. [Azure AKS MCP pull request 395] introduced the affected test.

  This pull request description was prepared with OpenAI Codex using
  GPT 5 and reviewed by the contributor.

  ## Things Done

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
  - [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
  [Nixpkgs pull request 551608]: https://github.com/NixOS/nixpkgs/pull/551608
  [Azure AKS MCP pull request 395]: https://github.com/Azure/aks-mcp/pull/395

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552659
base-commit: 2f1a474455d131c3cbed4b18879e13a69f628e27
