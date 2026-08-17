From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gloomberb: init at 0.10.4
Date: Mon, 17 Aug 2026 19:52:29 +0000
Message-ID: <553698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553698
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [gloomberb](https://github.com/gloom-sh/gloomberb), an open-source finance terminal (Bloomberg-style TUI), following the same packaging pattern as `opencode` / `filen-cli`:

- a fixed-output `node_modules` derivation that runs `bun install --frozen-lockfile` with `--os=* --cpu=*` (single hash across platforms),
- then `bun build --compile`, embedding the `@opentui/core` native package for the build platform.

Smoke-checked via `versionCheckHook` (`gloomberb version` → `0.10.4`) and the upstream OpenTUI native smoke command. `--os=* --cpu=*` keeps a single `node_modules` hash across `x86_64-linux`, `aarch64-linux`, `x86_64-darwin` and `aarch64-darwin`; Darwin builds are untested locally (added ad-hoc `codesign` like `opencode`).

> Disclosure: this contribution was prepared with assistance from opencode (deepseek-v4-flash); I reviewed and tested everything before submission. The commit carries the corresponding `Assisted-by:` trailer, per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553698
base-commit: a4162eb067c758ba34925d291cda29cea05d9a91
