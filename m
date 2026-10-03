From: "schickling-assistant" <schickling-assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tempo: 3.0.3 -> 3.1.0
Date: Sat, 03 Oct 2026 13:01:19 +0000
Message-ID: <569792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569792
X-GitHub-Login: schickling-assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Tempo to [3.1.0](https://github.com/grafana/tempo/releases/tag/v3.1.0). The release's `go.mod` requires Go 1.27.1, so use `buildGo127Module`. Keep fetching the opentelemetry-proto submodule and keep the upstream vendored dependencies (`vendorHash = null`).

Upgrade notes: newly written blocks default to vParquet5; existing vParquet4/vParquet3 blocks remain readable without migration. Explicitly pin `storage.trace.block.version: vParquet4` when retaining a rollback to an earlier release. Trace-by-ID sharding uses `blocks_per_shard` (default 30); `query_shards` remains as the compatibility fallback when `blocks_per_shard = 0`. Existing `live_store.max_trace_idle` remains supported. The release includes the query-frontend empty-queue shutdown fix (#7986).

Source hash measured with:
```
nix run nixpkgs#nix-prefetch-github -- grafana tempo --rev v3.1.0 --fetch-submodules --json
```
Result: revision `77fc4563d1135d0ca2656709c7384c278a9c67b0`, hash `sha256-xDFB8go1dVMDQBRpcD7CkNolLOjv8pyY1kyZZPIWJ9w=`. Plain `nix flake prefetch github:grafana/tempo/v3.1.0 --json` is not interchangeable: it omits the submodule and returned a different hash.

Evergreen capability gap: explicit `--flake-ref` and `--hash-source` planning rejects this source with `could not find pnpmDepsHash, bunDepsHash, or npmDepsHash for tempo`. Its planner supports JS dependency hash surfaces, not this fetchFromGitHub source. The deterministic fallback was explicitly approved and the capability gap recorded.

Build proof: the equivalent package override (same source/submodule hash, Go builder, version, flags, subPackages) built successfully on x86_64-linux. `tempo -version` reports 3.1.0 and go1.27.1. The exact declared single-binary config passes `tempo -config.verify true` (exit 0). `tempo-cli`, `tempo-query`, and `tempo-vulture` help entrypoints also executed successfully.

Isolated 3.1 runtime proof: 4,260.276 seconds continuous writes, 423,000
accepted load spans, zero failed requests. The repository spaced-burst
probe found 6,255/6,255 spans immediately, after idle and in backend-only
readback. SIGTERM exited 0 in 30.081s, without forced kill, within the
production 90s stop budget. Sampled peak RSS 653,748 KiB.
Baseline 3.0.3 also stopped cleanly (30.047s after 4,260.977s load), so this
does not reproduce/attribute the reported production shutdown failure.
The isolated runtime proof is recorded in [the deployment experiment](https://github.com/schickling/dotfiles/blob/08505d5118520d5bb37661a7459cecdb8011203b/context/observability/02-platform/.experiments/2026-09-26-tempo-live-store-spaced-burst-loss.md).

There are no declared `passthru.tests` for Tempo: evaluation of `builtins.attrNames (tempo.tests or {})` returns `[]`. No NixOS Tempo test exists in the inspected package tree. `doCheck = false` remains unchanged (upstream tests require Docker).

AI disclosure: this change and description were prepared with omp using OpenAI Codex gpt-6.1-sol; Johannes Schickling reviewed and approved the exact change and this PR text before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux (native pinned-fork package build passed)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests (none declared for Tempo)
  - [ ] Package tests at `passthru.tests` (none declared)
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran nixpkgs-review
- [ ] Tested basic functionality of all binary files (Tempo ingest/query/shutdown scenario and other binary help entrypoints; not full functional exercise of each tool)
- Nixpkgs Release Notes
  - [ ] Package update: when major or breaking
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update
- [x] Fits CONTRIBUTING.md/package conventions (minimal package update)
- [x] Follows automation/AI policy (Johannes Schickling reviewed the exact diff and PR text before submission)

Human review: Johannes Schickling reviewed the exact package diff and this PR text before submission.

## Native package and CI verification

The exact reviewed commit `7ad830300c203fc935b497d55680208e6952ea41` built successfully on x86_64-linux:
```
nix build github:schickling-assistant/nixpkgs/7ad830300c203fc935b497d55680208e6952ea41#legacyPackages.x86_64-linux.tempo --no-link --print-out-paths --option builders "" --option max-jobs 2 --cores 4
/nix/store/9ddla6bv7nd0zv5vz97mfxhll31hln27-tempo-3.1.0

$ /nix/store/9ddla6bv7nd0zv5vz97mfxhll31hln27-tempo-3.1.0/bin/tempo -version
tempo, version 3.1.0 (branch: <release>, revision: 3.1.0)
go version: go1.27.1
platform: linux/amd64
```
[PR CI](https://github.com/NixOS/nixpkgs/actions/runs/37124783640?pr=569792) passed, including [x86_64-linux evaluation](https://github.com/NixOS/nixpkgs/actions/runs/37124783640/job/111207835468), [aarch64-linux evaluation](https://github.com/NixOS/nixpkgs/actions/runs/37124783640/job/111207835477), and [aarch64-darwin evaluation](https://github.com/NixOS/nixpkgs/actions/runs/37124783640/job/111207835436). These are evaluation/lint/infrastructure checks, not evidence of native Tempo builds on ARM or Darwin; the native package build above is the x86_64-linux package proof.

Posted on behalf of @schickling
| field | value |
| --- | --- |
| `agent_identity` | unknown |
| `session` | unknown |
| `agent_persona` | unknown |
| `agent_supervisor` | unavailable |
| `agent_tool` | unknown |
| `agent_tool_version` | unknown |
| `agent_runtime` | unknown |
| `agent_model` | unknown |
| `worktree` | nixpkgs/2026-10-03-swift-tesla-9 |
| `tooling_profile` | dotfiles@7a9494a |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569792
base-commit: 777af8065726141f36a9d59a769729e212de7694
