From: "MukundaKatta" <MukundaKatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.{agent-budget,bedrock-ops,embspec}: init at 0.1.0
Date: Sat, 09 May 2026 20:26:18 +0000
Message-ID: <518492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518492
X-GitHub-Login: MukundaKatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds three new pure-Python packages from the [`@mukundakatta`](https://github.com/MukundaKatta) agent-stack family.

| Package | Description | Runtime deps |
|---|---|---|
| `python3Packages.agent-budget` | Production retry/budget primitive for LLM and agent calls; cost cap, structured per-attempt events, adversarial-loop detection | none (pure stdlib) |
| `python3Packages.bedrock-ops` | Production-grade boto3 toolkit for AWS Bedrock; throttle retry normalization, full TokenUsage, capability lookup, PII-safe Guardrails | `boto3`, `botocore` |
| `python3Packages.embspec` | Embedding pipeline ops + drift detection for production RAG; IndexManifest assertions, Drift-Adapter, neighbor-stability eval | `numpy` |

All three are Apache-2.0, Python 3.10+, pure-Python (`noarch`-equivalent), with `pyproject = true` and `uv-build` build backend (mirrors the existing `pkgs/development/python-modules/aio-pika` pattern).

Adds `mukundakatta` to `maintainers/maintainer-list.nix`.

### About the batched PR

These are three separate libraries from one maintainer ([all three are designed to compose](https://github.com/MukundaKatta/agent-budget); related project lineage). I batched them to make review more efficient — happy to split into three PRs if a maintainer prefers.

### Disclosure

I did not have `nix` installed locally and could not run `nix-build` to verify the derivations before submission. Reviewers, please flag any convention slips and I'll iterate. Each derivation:

- Uses `fetchurl` against the GitHub Release sdist (stable URL, sha256 verified)
- `postPatch` relaxes the upstream `uv_build>=0.11.7,<0.12.0` constraint to match the upstream `aio-pika` pattern
- Skips `doCheck` because the unit tests are not included in the sdist; relies on `pythonImportsCheck` to verify the package imports cleanly with all dependencies resolved

### Things done

- [x] Built on platform(s)
  - [ ] x86_64-linux (not run locally — nix not available; awaits CI)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For new packages, the appropriate license has been selected
- [x] All paths checked alphabetically (`python-packages.nix`, `maintainer-list.nix`)
- [x] Sources point at versioned tarballs with sha256 hashes
- [x] Maintainer added themselves

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518492
base-commit: 79426d72f3d218120a7d018a754a027033c186ad
