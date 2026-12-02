From: "jaoleal" <jaoleal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] florestad: init at 0.10.0; floresta-cli: init at 0.6.0
Date: Wed, 02 Dec 2026 10:35:59 +0000
Message-ID: <596547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596547
X-GitHub-Login: jaoleal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Floresta](https://github.com/getfloresta/Floresta), a lightweight Bitcoin full node
built on Utreexo accumulators, as two packages:

- `florestad` 0.10.0, the node daemon
- `floresta-cli` 0.6.0, its JSON-RPC command-line client

Release notes: https://github.com/getfloresta/Floresta/releases/tag/v0.10.0

I contribute to Floresta upstream and maintain its Nix packaging in [getfloresta/floresta-nix](https://github.com/getfloresta/floresta-nix), and I intend to maintain both packages here.

### Why two packages

Upstream does not allow both binaries to be built in one cargo invocation. `florestad`
pulls in `floresta-rpc` with its `async` feature, cargo unifies features across the
invocation, and a const assert in `bin/floresta-cli/src/main.rs` fails the build when that
feature is on. Upstream's own `just install` runs two separate `cargo install` calls for
the same reason. `floresta-cli` inherits `src` and `cargoDeps` from `florestad`, so the
source and the vendored dependencies are fetched and hashed once.

### Why `floresta-cli` is at 0.6.0

The CLI crate is versioned independently of the Floresta release it ships in. The package
uses the crate's own version, so `versionCheckHook` works and will fail the build if a
future release bumps the CLI without the package following.

### Build notes

- `libbitcoinkernel-sys` vendors the Bitcoin Core kernel and builds it with CMake. Nothing
  is downloaded at build time. It needs `cmake` and Boost headers; `CMAKE_PREFIX_PATH` is
  set because cargo invokes CMake itself, outside the cmake setup hook.
- `pkg-config` and `zstd` are needed by the test build: `zstd-sys`, a dev-dependency of
  three workspace crates, probes for a system libzstd.
- `florestad` runs the whole workspace test suite except `floresta-cli` (tested in its own
  package) and the cargo-fuzz harness. No individual tests are skipped.
- `floresta-rpc` has tests that spawn `target/{release,debug}/florestad`. They are compiled
  out here because the `async` feature is on, which is what we want: that path does not
  exist under the `--target` layout. Tracked upstream in getfloresta/Floresta#1460.

### Testing

| System | How | Sandbox | Result |
|---|---|---|---|
| x86_64-linux | qemu emulation in the nix-darwin linux-builder | on | built, 493 tests passed |
| aarch64-linux | native in the nix-darwin linux-builder | on | built, 493 tests passed |
| aarch64-darwin | native | off | built, 493 tests passed |

`nixpkgs-review rev HEAD -b <base>` was run locally for the three systems. Both binaries
were executed by `versionCheckHook` on each.

### AI disclosure

The Nix expressions were written with Claude Code (Claude Opus 5) under my direction. I
reviewed the final diff and ran the builds above. The commits carry `Assisted-by:`
trailers. This description was drafted with Claude and edited by me.

## Things done

- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [ ] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR.
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596547
base-commit: 43844b09b2316c3e6c5949429378742b263e003d
