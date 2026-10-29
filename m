From: "ARKHE Developer" <developer@arkhe.os>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] arkhe: validate all packages and isolated VM reproduction
Date: Thu, 29 Oct 2026 21:26:40 +0000
Message-ID: <580690.patch.c52d666f12a6@nixpkgs.nixlore.dev>
In-Reply-To: <580690@nixpkgs.nixlore.dev>
References: <580690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580690/commits/c52d666f12a6eaaca1ba7f97bef01c336dadbbf9
X-GitHub-Login: rafael-arkhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/arkhe-nix.yml               |    4 +-
 arkhe/.gitattributes                          |    6 +
 arkhe/CHANGELOG.md                            |    8 +
 arkhe/README.md                               |   33 +-
 arkhe/checks/default.nix                      |   12 +-
 arkhe/checks/fixtures/mmr/1-leaves.json       |   39 +
 arkhe/checks/fixtures/mmr/3-leaves.json       |   84 ++
 arkhe/checks/fixtures/mmr/4-leaves.json       |  105 ++
 arkhe/checks/fixtures/mmr/5-leaves.json       |  128 ++
 arkhe/checks/fixtures/mmr/7-leaves.json       |  176 +++
 arkhe/checks/repro-vm.nix                     |   35 +
 arkhe/checks/wasm-smoke.cjs                   |   36 +
 arkhe/default.nix                             |   20 +-
 arkhe/docs/INTEGRATION-REVIEW.md              |   53 +-
 .../docs/adr/0001-flake-overlay-e-pacotes.md  |    4 +-
 arkhe/docs/packages.md                        |   11 +-
 arkhe/docs/reproducibility.md                 |   12 +-
 arkhe/docs/validation/full/arkhe-ask.log      |  337 +++++
 .../docs/validation/full/arkhe-crm-bridge.log |  112 ++
 arkhe/docs/validation/full/arkhe-ollama.log   |  128 ++
 .../validation/full/arkhe-python-gate.log     |   82 ++
 arkhe/docs/validation/full/arkhe-runtime.log  |  226 +++
 .../validation/full/arkhe-sql-migrate.log     |  182 +++
 arkhe/docs/validation/full/arkhe-twin.log     |   97 ++
 arkhe/docs/validation/full/arkhe.log          |    4 +
 arkhe/docs/validation/full/flake-check.log    |   69 +
 arkhe/docs/validation/full/flake-eval.log     |  117 ++
 arkhe/docs/validation/full/host-results.json  |   61 +
 arkhe/docs/validation/full/provenance.json    |   34 +
 arkhe/docs/validation/full/status.txt         |    8 +
 arkhe/docs/validation/results.json            |   14 +-
 arkhe/docs/validation/vm/comparison.json      |   83 ++
 arkhe/docs/validation/vm/console.log          |  396 +++++
 arkhe/docs/validation/vm/environment.json     |   15 +
 arkhe/docs/validation/vm/expected-host.json   |   52 +
 .../vm/final-seed/expected-host.json          |   52 +
 .../validation/vm/final-seed/seed-paths.json  |   36 +
 arkhe/docs/validation/vm/guest-results.json   |   95 ++
 arkhe/docs/validation/vm/guest/arkhe-ask.log  |    3 +
 .../validation/vm/guest/arkhe-crm-bridge.log  |    3 +
 .../vm/guest/arkhe-initial-seed-failure.log   | 1305 +++++++++++++++++
 .../docs/validation/vm/guest/arkhe-ollama.log |  127 ++
 .../validation/vm/guest/arkhe-python-gate.log |    1 +
 .../validation/vm/guest/arkhe-runtime.log     |  226 +++
 .../validation/vm/guest/arkhe-sql-migrate.log |  182 +++
 arkhe/docs/validation/vm/guest/arkhe-twin.log |   97 ++
 .../validation/vm/guest/arkhe-verify-wasm.log |    1 +
 .../docs/validation/vm/guest/arkhe-verify.log |  344 +++++
 arkhe/docs/validation/vm/guest/arkhe.log      |    4 +
 .../vm/guest/prebuild-arkhe-ask.log           |  338 +++++
 .../vm/guest/prebuild-arkhe-crm-bridge.log    |  113 ++
 .../vm/guest/prebuild-arkhe-python-gate.log   |   83 ++
 .../vm/guest/prebuild-arkhe-twin.log          |    2 +
 .../vm/guest/prebuild-arkhe-verify-wasm.log   |   85 ++
 arkhe/docs/validation/vm/guest/results.json   |   95 ++
 arkhe/docs/validation/vm/seed-paths.json      |   41 +
 arkhe/docs/vm-reproduction.md                 |   63 +
 arkhe/flake.nix                               |    4 +-
 arkhe/pkgs/arkhe-verify-wasm.nix              |   15 +-
 arkhe/scripts/compare-reproduction.py         |   27 +
 arkhe/scripts/reproduce-in-guest.py           |   51 +
 arkhe/scripts/seed-reproduction-guest.py      |   86 ++
 62 files changed, 6179 insertions(+), 83 deletions(-)
 create mode 100644 arkhe/checks/fixtures/mmr/1-leaves.json
 create mode 100644 arkhe/checks/fixtures/mmr/3-leaves.json
 create mode 100644 arkhe/checks/fixtures/mmr/4-leaves.json
 create mode 100644 arkhe/checks/fixtures/mmr/5-leaves.json
 create mode 100644 arkhe/checks/fixtures/mmr/7-leaves.json
 create mode 100644 arkhe/checks/repro-vm.nix
 create mode 100644 arkhe/checks/wasm-smoke.cjs
 create mode 100644 arkhe/docs/validation/full/arkhe-ask.log
 create mode 100644 arkhe/docs/validation/full/arkhe-crm-bridge.log
 create mode 100644 arkhe/docs/validation/full/arkhe-ollama.log
 create mode 100644 arkhe/docs/validation/full/arkhe-python-gate.log
 create mode 100644 arkhe/docs/validation/full/arkhe-runtime.log
 create mode 100644 arkhe/docs/validation/full/arkhe-sql-migrate.log
 create mode 100644 arkhe/docs/validation/full/arkhe-twin.log
 create mode 100644 arkhe/docs/validation/full/arkhe.log
 create mode 100644 arkhe/docs/validation/full/flake-check.log
 create mode 100644 arkhe/docs/validation/full/flake-eval.log
 create mode 100644 arkhe/docs/validation/full/host-results.json
 create mode 100644 arkhe/docs/validation/full/provenance.json
 create mode 100644 arkhe/docs/validation/full/status.txt
 create mode 100644 arkhe/docs/validation/vm/comparison.json
 create mode 100644 arkhe/docs/validation/vm/console.log
 create mode 100644 arkhe/docs/validation/vm/environment.json
 create mode 100644 arkhe/docs/validation/vm/expected-host.json
 create mode 100644 arkhe/docs/validation/vm/final-seed/expected-host.json
 create mode 100644 arkhe/docs/validation/vm/final-seed/seed-paths.json
 create mode 100644 arkhe/docs/validation/vm/guest-results.json
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-ask.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-crm-bridge.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-initial-seed-failure.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-ollama.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-python-gate.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-runtime.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-sql-migrate.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-twin.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-verify-wasm.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe-verify.log
 create mode 100644 arkhe/docs/validation/vm/guest/arkhe.log
 create mode 100644 arkhe/docs/validation/vm/guest/prebuild-arkhe-ask.log
 create mode 100644 arkhe/docs/validation/vm/guest/prebuild-arkhe-crm-bridge.log
 create mode 100644 arkhe/docs/validation/vm/guest/prebuild-arkhe-python-gate.log
 create mode 100644 arkhe/docs/validation/vm/guest/prebuild-arkhe-twin.log
 create mode 100644 arkhe/docs/validation/vm/guest/prebuild-arkhe-verify-wasm.log
 create mode 100644 arkhe/docs/validation/vm/guest/results.json
 create mode 100644 arkhe/docs/validation/vm/seed-paths.json
 create mode 100644 arkhe/docs/vm-reproduction.md
 create mode 100755 arkhe/scripts/compare-reproduction.py
 create mode 100755 arkhe/scripts/reproduce-in-guest.py
 create mode 100755 arkhe/scripts/seed-reproduction-guest.py

[nixlore: this patch is 368272 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/.github/workflows/arkhe-nix.yml b/.github/workflows/arkhe-nix.yml
diff --git a/arkhe/.gitattributes b/arkhe/.gitattributes
diff --git a/arkhe/CHANGELOG.md b/arkhe/CHANGELOG.md
diff --git a/arkhe/README.md b/arkhe/README.md
diff --git a/arkhe/checks/default.nix b/arkhe/checks/default.nix
diff --git a/arkhe/checks/fixtures/mmr/1-leaves.json b/arkhe/checks/fixtures/mmr/1-leaves.json
diff --git a/arkhe/checks/fixtures/mmr/3-leaves.json b/arkhe/checks/fixtures/mmr/3-leaves.json
diff --git a/arkhe/checks/fixtures/mmr/4-leaves.json b/arkhe/checks/fixtures/mmr/4-leaves.json
diff --git a/arkhe/checks/fixtures/mmr/5-leaves.json b/arkhe/checks/fixtures/mmr/5-leaves.json
diff --git a/arkhe/checks/fixtures/mmr/7-leaves.json b/arkhe/checks/fixtures/mmr/7-leaves.json
diff --git a/arkhe/checks/repro-vm.nix b/arkhe/checks/repro-vm.nix
diff --git a/arkhe/checks/wasm-smoke.cjs b/arkhe/checks/wasm-smoke.cjs
diff --git a/arkhe/default.nix b/arkhe/default.nix
diff --git a/arkhe/docs/INTEGRATION-REVIEW.md b/arkhe/docs/INTEGRATION-REVIEW.md
diff --git a/arkhe/docs/adr/0001-flake-overlay-e-pacotes.md b/arkhe/docs/adr/0001-flake-overlay-e-pacotes.md
diff --git a/arkhe/docs/packages.md b/arkhe/docs/packages.md
diff --git a/arkhe/docs/reproducibility.md b/arkhe/docs/reproducibility.md
diff --git a/arkhe/docs/validation/full/arkhe-ask.log b/arkhe/docs/validation/full/arkhe-ask.log
diff --git a/arkhe/docs/validation/full/arkhe-crm-bridge.log b/arkhe/docs/validation/full/arkhe-crm-bridge.log
diff --git a/arkhe/docs/validation/full/arkhe-ollama.log b/arkhe/docs/validation/full/arkhe-ollama.log
diff --git a/arkhe/docs/validation/full/arkhe-python-gate.log b/arkhe/docs/validation/full/arkhe-python-gate.log
diff --git a/arkhe/docs/validation/full/arkhe-runtime.log b/arkhe/docs/validation/full/arkhe-runtime.log
diff --git a/arkhe/docs/validation/full/arkhe-sql-migrate.log b/arkhe/docs/validation/full/arkhe-sql-migrate.log
diff --git a/arkhe/docs/validation/full/arkhe-twin.log b/arkhe/docs/validation/full/arkhe-twin.log
diff --git a/arkhe/docs/validation/full/arkhe.log b/arkhe/docs/validation/full/arkhe.log
diff --git a/arkhe/docs/validation/full/flake-check.log b/arkhe/docs/validation/full/flake-check.log
diff --git a/arkhe/docs/validation/full/flake-eval.log b/arkhe/docs/validation/full/flake-eval.log
diff --git a/arkhe/docs/validation/full/host-results.json b/arkhe/docs/validation/full/host-results.json
diff --git a/arkhe/docs/validation/full/provenance.json b/arkhe/docs/validation/full/provenance.json
diff --git a/arkhe/docs/validation/full/status.txt b/arkhe/docs/validation/full/status.txt
diff --git a/arkhe/docs/validation/results.json b/arkhe/docs/validation/results.json
diff --git a/arkhe/docs/validation/vm/comparison.json b/arkhe/docs/validation/vm/comparison.json
diff --git a/arkhe/docs/validation/vm/console.log b/arkhe/docs/validation/vm/console.log
diff --git a/arkhe/docs/validation/vm/environment.json b/arkhe/docs/validation/vm/environment.json
diff --git a/arkhe/docs/validation/vm/expected-host.json b/arkhe/docs/validation/vm/expected-host.json
diff --git a/arkhe/docs/validation/vm/final-seed/expected-host.json b/arkhe/docs/validation/vm/final-seed/expected-host.json
diff --git a/arkhe/docs/validation/vm/final-seed/seed-paths.json b/arkhe/docs/validation/vm/final-seed/seed-paths.json
diff --git a/arkhe/docs/validation/vm/guest-results.json b/arkhe/docs/validation/vm/guest-results.json
diff --git a/arkhe/docs/validation/vm/guest/arkhe-ask.log b/arkhe/docs/validation/vm/guest/arkhe-ask.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-crm-bridge.log b/arkhe/docs/validation/vm/guest/arkhe-crm-bridge.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-initial-seed-failure.log b/arkhe/docs/validation/vm/guest/arkhe-initial-seed-failure.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-ollama.log b/arkhe/docs/validation/vm/guest/arkhe-ollama.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-python-gate.log b/arkhe/docs/validation/vm/guest/arkhe-python-gate.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-runtime.log b/arkhe/docs/validation/vm/guest/arkhe-runtime.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-sql-migrate.log b/arkhe/docs/validation/vm/guest/arkhe-sql-migrate.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-twin.log b/arkhe/docs/validation/vm/guest/arkhe-twin.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-verify-wasm.log b/arkhe/docs/validation/vm/guest/arkhe-verify-wasm.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe-verify.log b/arkhe/docs/validation/vm/guest/arkhe-verify.log
diff --git a/arkhe/docs/validation/vm/guest/arkhe.log b/arkhe/docs/validation/vm/guest/arkhe.log
diff --git a/arkhe/docs/validation/vm/guest/prebuild-arkhe-ask.log b/arkhe/docs/validation/vm/guest/prebuild-arkhe-ask.log
diff --git a/arkhe/docs/validation/vm/guest/prebuild-arkhe-crm-bridge.log b/arkhe/docs/validation/vm/guest/prebuild-arkhe-crm-bridge.log
diff --git a/arkhe/docs/validation/vm/guest/prebuild-arkhe-python-gate.log b/arkhe/docs/validation/vm/guest/prebuild-arkhe-python-gate.log
diff --git a/arkhe/docs/validation/vm/guest/prebuild-arkhe-twin.log b/arkhe/docs/validation/vm/guest/prebuild-arkhe-twin.log
diff --git a/arkhe/docs/validation/vm/guest/prebuild-arkhe-verify-wasm.log b/arkhe/docs/validation/vm/guest/prebuild-arkhe-verify-wasm.log
diff --git a/arkhe/docs/validation/vm/guest/results.json b/arkhe/docs/validation/vm/guest/results.json
diff --git a/arkhe/docs/validation/vm/seed-paths.json b/arkhe/docs/validation/vm/seed-paths.json
diff --git a/arkhe/docs/vm-reproduction.md b/arkhe/docs/vm-reproduction.md
diff --git a/arkhe/flake.nix b/arkhe/flake.nix
diff --git a/arkhe/pkgs/arkhe-verify-wasm.nix b/arkhe/pkgs/arkhe-verify-wasm.nix
diff --git a/arkhe/scripts/compare-reproduction.py b/arkhe/scripts/compare-reproduction.py
diff --git a/arkhe/scripts/reproduce-in-guest.py b/arkhe/scripts/reproduce-in-guest.py
diff --git a/arkhe/scripts/seed-reproduction-guest.py b/arkhe/scripts/seed-reproduction-guest.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/c52d666f12a6eaaca1ba7f97bef01c336dadbbf9.patch
