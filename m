From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rea: init at 6.5.0
Date: Fri, 16 Oct 2026 00:50:20 +0000
Message-ID: <574658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes

Adds [rea](https://github.com/morluto/rea), a reverse-engineering CLI and MCP server (published on npm as [`rea-agents`](https://www.npmjs.com/package/rea-agents)) that drives AI agents to analyze applications, from app behavior down to native binaries.

Packaging notes:

- Builds from the official npm tarball, which ships prebuilt `dist/` — building from source would require the upstream turbo monorepo toolchain. The tarball contains no lockfile, so the matching `package-lock.json` is fetched from the upstream release tag (`rea-agents-<version>`, no `v` prefix) instead of vendoring it into the tree.
- `--ignore-scripts` is required: `frida` (optional dependency) installs a platform binary via `prebuild-install`, which cannot work in the sandbox. Upstream's `allowScripts` manifest declares `frida@17.23.2` as the only dependency that needs an install script, so nothing else is affected.
- The leftover frida JS binding is removed in `postInstall` so that frida reports as missing, instead of failing at load time with a misleading error. Dynamic instrumentation via frida is therefore not available in this package; it is an optional feature — the commands exercised in smoke testing work without it.
- `ps` from `procps` is wrapped into `PATH` — upstream requires it for Linux owned-process analysis.
- `passthru.updateScript` is a custom script: the pinned hashes span two upstream sources (npm tarball + GitHub lockfile), which `nix-update` cannot handle. The script rewrites the version/src/lockfile anchors and reports the remaining manual `npmDepsHash` step.
- `meta.platforms` is `linux` for now — only x86_64-linux was tested, and I have no aarch64-linux or darwin machines to verify on. aarch64-linux is included in `platforms.linux` but unverified; happy to narrow if preferred.

Disclosure: this contribution was prepared with AI assistance (opencode, GLM-5.3), with human review of the packaging decisions and local verification of the build and CLI/MCP smoke tests. The commit carries the corresponding `Assisted-by:` trailer.

Adding myself (`luochen1990`) as maintainer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`rea --version`, `rea --help`, and an MCP `initialize` handshake over stdio; `rea-agents` is the same entry script)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (not run; built and smoke-tested locally instead)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574658
base-commit: c363a22e72f26aa7a9580126b32fe858f00fa68f
