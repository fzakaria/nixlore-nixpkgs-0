From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 27 Jul 2026 13:51:40 +0000
Message-ID: <546306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the E2B Python SDK packages, which have been stuck on 1.5.1 since they were
introduced in #416767 (June 2025), to the current releases:

- `python3Packages.e2b`: 1.5.1 -> 2.39.1 ([changelog](https://github.com/e2b-dev/E2B/releases))
- `python3Packages.e2b-code-interpreter`: 1.5.1 -> 2.9.1 ([changelog](https://github.com/e2b-dev/code-interpreter/releases))

The 2.x SDK replaced its transport stack, so four new dependencies are packaged first:

- `python3Packages.pyqwest`: init at 0.9.0 — reqwest-based HTTP client (Rust extension via maturin)
- `python3Packages.protobuf-py`: init at 0.1.1 — Buf's idiomatic protobuf runtime for Python
- `python3Packages.protobuf-py-ext`: init at 0.1.1 — the Rust codec accelerator `protobuf-py`
  declares as a dependency
- `python3Packages.connectrpc`: init at 0.11.1 — Connect RPC runtime, used by the SDK to talk
  to the in-sandbox agent

`e2b` also moved from poetry-core to uv-build, and dropped `httpcore` and google's `protobuf`.

## Sources

Four of the six fetch from the repo by tag; the two that cannot say why in the expression:

| package | source | reason |
| --- | --- | --- |
| `pyqwest` | `fetchFromGitHub` (tag) | |
| `connectrpc` | `fetchFromGitHub` (tag) | |
| `e2b` | `fetchFromGitHub` (tag) | |
| `e2b-code-interpreter` | `fetchFromGitHub` (tag) | |
| `protobuf-py` | `fetchPypi` | No tag on GitHub for 0.1.1 — upstream's only tag is `v0.2.0`, which neither `connectrpc` (`protobuf-py==0.1.1`) nor `e2b` (`<0.2`) accepts yet |
| `protobuf-py-ext` | `fetchPypi` | Same repo, same missing tag; held in lockstep with `protobuf-py` |

Both e2b repositories used to tag one commit *before* the version bump, which is why an earlier
revision of this PR used `fetchPypi`. That is fixed upstream in both now, and the versions here
are the first correctly-tagged releases of each: `@e2b/python-sdk@2.36.0` onwards and
`@e2b/code-interpreter-python@2.9.1`. Note the versions are load-bearing on each other —
`e2b-code-interpreter` 2.9.1 requires `e2b ^2.39.1`, which in turn requires
`pyqwest >=0.9.0,<0.10`, so all three move together.

## Other changes worth calling out

- `e2b-code-interpreter` no longer inherits its version from `e2b`. The two packages live in
  separate repositories and version independently (2.9.1 vs 2.39.1), so the `inherit` produced
  a nonexistent tag as soon as they diverged.
- `meta.license` corrected from `asl20` to `mit` for both. The SDK sources
  (`packages/python-sdk/LICENSE`, `python/LICENSE`) and the PyPI metadata are MIT; only the
  monorepo root is Apache-2.0.
- `meta.description` reworded on both e2b packages — the previous values started with the
  package name, which `pkgs/README.md` disallows (and the `e2b` one was ungrammatical).
- `protobuf-py`'s accelerator `protobuf-py-ext` is packaged rather than stripped. Its
  environment markers cover every platform nixpkgs builds for, so it is a required dependency
  there, not an optional extra; `protobuf` silently falls back to a pure Python codec when it
  is absent, which would have put nixpkgs users on a slower path than upstream's wheels with
  no signal. Verified that `protobuf._native_message.NativeMessageClass` is
  `protobuf_ext.NativeMessage` in the built environment, and that the SDK's generated envd
  message classes really do inherit the native base.
- `pyqwest` needs `--cfg reqwest_unstable --cfg tokio_unstable`; reqwest's `http3` feature does
  not compile without them. Upstream sets them under `[build]` in `.cargo/config.toml`, which
  cargo ignores once `cargoSetupHook` has appended its own `[target.<host>]` rustflags — cargo
  picks exactly one rustflags source. Rather than set `RUSTFLAGS` (which wins over *all* config
  sources and so drops nixpkgs' `-Cforce-frame-pointers=yes`, and `-Ctarget-feature=±crt-static`
  when cross-compiling), the expression retargets upstream's section to `cfg(all())`, which
  cargo joins with the host section. Checked with a real cargo that all three flags reach
  rustc under the joined form and that the `RUSTFLAGS` form drops the frame-pointer flag.
- `pyqwest` deliberately does *not* carry the `-Wno-error=stringop-overflow` workaround that
  `aws-lc` and the tree's other aws-lc-sys consumers (`qh3`, `albyhub`) apply on GNU compilers.
  I checked: `aws-lc-sys` 0.41.0 compiles clean with GCC 15.3 (the version in nixpkgs) even
  with `-D_FORTIFY_SOURCE=3` and `-Werror=stringop-overflow` forced on. `aws-lc`'s own comment
  says the flag was "Needed with GCC 12", so those look stale rather than load-bearing.

Nothing else in nixpkgs depends on either e2b package.

## Tests

Three of the six run part of upstream's suite:

- **`e2b`: 256 tests pass.** Everything under `tests/{async,sync,bugs}` drives a real sandbox
  and needs an API key, but the tests at the root of `tests/` exercise the new transport stack
  — envd codec, retry transport, stream reset, plain-HTTP errors, interceptors, request
  timeouts — against an in-process envd frame server.
- **`connectrpc`: 219 tests pass.** Two files are skipped: `test_grpc.py` needs `pyvoy` and
  `test_example.py` drives a Flask app from the unpublished `example` workspace member.
- **`e2b-code-interpreter`: 6 tests pass** (`tests/test_sandbox_url.py`). The rest of that suite,
  `tests/charts` included, renders inside a real sandbox and needs an API key.

The other three are `pythonImportsCheck` only, each with the reason in the expression:

- `pyqwest` — the suite spins up local HTTP/1, HTTP/2 and HTTP/3 servers through `pyvoy`, which
  is not packaged in nixpkgs.
- `protobuf-py` / `protobuf-py-ext` — the suite is not in the sdist and there is no git tag for
  0.1.1. Note that `protobuf` swallows an `ImportError` from `protobuf_ext`, so
  `protobuf-py-ext`'s own import check is what guards the accelerator.

`connectrpc`'s import check is on `connectrpc.client` and `connectrpc.server` rather than the
top-level module, which only re-exports `__version__` and would not have loaded pyqwest or
protobuf.

Beyond that, the built packages were exercised against the live E2B API — sandbox create,
remote command execution (including a 200-line streamed-output run, which is the protobuf hot
path), file write/read/list, `get_info`, and `e2b_code_interpreter`'s `run_code`.

## On maintainership

I'm listed on all six: alongside @GaetanLepage on the two e2b packages, which I work on
upstream, and as sole maintainer of the four new dependencies. None of those four upstreams
currently has any Nix presence, so if anyone on the Python team would like to co-maintain
`pyqwest`, `protobuf-py`, `protobuf-py-ext` or `connectrpc`, please do — they are all thin
expressions, but they are third-party libraries I don't control.

### Automation disclosure

Per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy):
these expressions, the commit messages, and this summary were drafted with Claude Code
(Claude Opus 5), as disclosed by the `Assisted-by:` trailer on each commit. Every package was
built and its behaviour checked as described above before submission, and I am accountable for
the contents.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. Each of the six packages was built individually instead,
      and every commit was checked to evaluate on its own. The set evaluates for Python 3.12
      through 3.14; on 3.11 `pyqwest` cannot evaluate because `opentelemetry-api` pulls in a
      sphinx that does not support 3.11, which is pre-existing on master.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. (No binaries;
      the library functionality was exercised against the live API as described above.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546306
base-commit: 6a93c88c15749c834a0f47f8ec2568fc6297af82
