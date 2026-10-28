From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] knip: init at 6.43.0
Date: Wed, 28 Oct 2026 20:17:14 +0000
Message-ID: <580218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580218
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [knip](https://knip.dev), a tool that finds and fixes unused files, dependencies and exports in JavaScript and TypeScript projects. ISC licensed, actively maintained ([releases](https://github.com/webpro-nl/knip/releases)).

## Summary
```text
pkgs/by-name/kn/knip/package.nix
  src        fetchFromGitHub webpro-nl/knip, tag knip@6.43.0
  pnpmDeps   fetchPnpmDeps (pnpm_11, fetcherVersion 5, pnpmWorkspaces = [ "knip" ])
  build      pnpm run generate-plugin-defs; tsc  # tsc = typescript_7 from nixpkgs (built from source)
  install    pnpm --filter knip deploy --prod    # -> $out/lib/knip
             makeWrapper nodejs-slim -> $out/bin/knip
  check      versionCheckHook
```
Notes:
- Upstream is a pnpm monorepo; only the `knip` workspace's dependencies are fetched.
- Upstream's build pins `typescript@7.0.2`, whose npm package ships a prebuilt Go binary. The build uses nixpkgs' `typescript_7` (same version, built from source) instead; the resulting `dist/` is byte-identical.
- `oxc-parser` and `oxc-resolver` are runtime dependencies with prebuilt native bindings (plus a WASM fallback) from npm, so `meta.sourceProvenance` lists `binaryNativeCode` and `binaryBytecode`. Building those from source is possible but left for a follow-up.
- The runtime only spawns `git` and the project's own formatters, never `npm`/`npx`, so the wrapper uses `nodejs-slim`.
- The `knip-bun` entry point isn't wrapped, because it would add `bun` to the closure. I tested it with bun 1.3.10 and it gives the same results as `knip`.

## Evidence

Smoke test on a small fixture (an orphan file, an unused export, an unused dependency):
```console
$ ./result/bin/knip --no-progress
Unused files (1)
orphan.ts
Unused dependencies (1)
left-pad  package.json
Unused exports (1)
unusedExport  used.ts:2:14
$ ./result/bin/knip --fix --no-progress   # removes the export keyword and the dependency
```
`nixpkgs-review rev HEAD` on x86_64-linux: 1 package built (`knip`).

## Merge Danger

**Door:** two-way

**Blast Radius:** none (new leaf package, no dependents)

## AI disclosure

The package expression and this description were drafted with Claude Code (Claude Opus 5.5). I reviewed the expression and the test results; the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580218
base-commit: 869635b0996da96143da41a234e7e2b25b1aff56
