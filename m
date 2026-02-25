From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] polymarket-agents: init
Date: Wed, 25 Feb 2026 17:40:54 +0000
Message-ID: <494097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494097
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `polymarket-agents`, an AI-powered autonomous trading CLI for Polymarket prediction markets
- Add 5 new Python module dependencies: `tavily-python`, `newsapi-python`, `poly-eip712-structs`, `py-order-utils`, `py-clob-client`
- Patch web3 v7 compatibility (`geth_poa_middleware` → `ExtraDataToPOAMiddleware`)

## Details
[Polymarket/agents](https://github.com/Polymarket/agents) is a Python CLI application that provides AI-powered autonomous trading on Polymarket prediction markets using LangChain, OpenAI, and various market data connectors.

The upstream project lacks standard Python packaging (no `setup.py`/`pyproject.toml`), so a `setup.py` is synthesized at build time following the `boxflat` pattern. Missing `__init__.py` files are also created for the implicit namespace packages.

### New packages
| Package | Version | Source |
|---------|---------|--------|
| `tavily-python` | 0.3.5 | PyPI |
| `newsapi-python` | 0.2.7 | PyPI |
| `poly-eip712-structs` | 0.0.1 | GitHub (Polymarket fork) |
| `py-order-utils` | 0.3.2 | GitHub (Polymarket) |
| `py-clob-client` | 0.17.5 | GitHub (Polymarket) |
| `polymarket-agents` | unstable-2024-11-05 | GitHub (Polymarket) |

## Test plan
- [x] `nix-build -A python3Packages.tavily-python` succeeds
- [x] `nix-build -A python3Packages.newsapi-python` succeeds
- [x] `nix-build -A python3Packages.poly-eip712-structs` succeeds
- [x] `nix-build -A python3Packages.py-order-utils` succeeds
- [x] `nix-build -A python3Packages.py-clob-client` succeeds
- [x] `nix-build -A polymarket-agents` succeeds
- [x] `polymarket-agents` binary runs (fails at API key check as expected without credentials)
- [x] `nix fmt` passes on all files

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494097
base-commit: 2adbe4cf481c912940cd9c94b5a23a0209bb7d3b
