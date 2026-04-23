From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.cohere: 5.21.1 -> 6.1.0
Date: Thu, 23 Apr 2026 01:28:08 +0000
Message-ID: <512614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512614
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #508147.

Cohere 6.x introduced optional dependency groups (`aiohttp` and `oci`) in
`pyproject.toml` and dropped `httpx-sse` from core dependencies. This PR
exposes the new extras via `optional-dependencies` and removes the obsolete
`httpx-sse` dependency and its `pythonRelaxDeps` entry, addressing
@NickCao's review feedback on the original auto-update PR.

Changelog: https://github.com/cohere-ai/cohere-python/releases/tag/6.1.0

## Things done

- Built on NixOS
- `python3Packages.cohere` builds successfully; `pythonImportsCheck` passes
- `optional-dependencies` verified to expose `aiohttp` and `oci`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512614
base-commit: 79ea52a87123e16d66023d373a54490dfb8a70ff
