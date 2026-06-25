From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] authentik: add updateScript
Date: Thu, 25 Jun 2026 19:56:17 +0000
Message-ID: <535380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535380
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an automatic update script for authentik.

This is split out from NixOS/nixpkgs#523484 and stacked on the package-update branch. Once the version update lands, this can be retargeted to `NixOS:master` if needed.

What changed:
- move authentik source and dependency hashes into `source.json`
- add `passthru.updateDeps` for the source, cargo, Go vendor, website npm, and webui dependency outputs
- add `passthru.updateScript` backed by `update.py`
- support update.nix commit output for `authentik,authentik-outposts`

Based on the updateScript work from Fabian Möller in NixOS/nixpkgs#534259.

Validation:
- `ruff check pkgs/by-name/au/authentik/update.py`
- `ruff format --check pkgs/by-name/au/authentik/update.py`
- `nix-instantiate --eval --strict -A authentik.updateScript.supportedFeatures`
- `./pkgs/by-name/au/authentik/update.py --authentik 2026.5.3 --generate`
- `nix-instantiate --eval --strict -A authentik.version`

Automation disclosure: this PR was prepared with assistance from OpenAI Codex, with manual review before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535380
base-commit: 12d53abe5bf10b4dc5871e6bd4437e81422c1179
