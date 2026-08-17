From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fastmcp-slim: fix Python 3.14 partial hints
Date: Mon, 17 Aug 2026 19:24:33 +0000
Message-ID: <553692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553692
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply FastMCP's upstream Python 3.14 `functools.partial` type-hint fix to the nested `fastmcp_slim` source tree.

Add a Python 3.14 install check that verifies the unbound `items: list[Item]` annotation is retained while the bound `prefix` parameter is omitted. The existing full-package patch remains unchanged.

Resolves #553478

## Verification

- `nix-build --no-out-link -A python314Packages.fastmcp-slim`
- `nix-build --no-out-link -A python314Packages.fastmcp` (`5787 passed, 8 skipped, 14 xfailed`)
- `nixpkgs-review wip --no-shell --print-result -p python314Packages.fastmcp-slim -p python314Packages.fastmcp`
- `./ci/nixpkgs-vet.sh master`
- `nix-shell --run 'treefmt pkgs/development/python-modules/fastmcp-slim/default.nix'`

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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

Assisted-by: OpenAI Codex (GPT-5). I reviewed and take responsibility for this contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553692
base-commit: d30c79b5224640297f33a28d1e7f4e3882f700ac
