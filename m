From: "jonscoresby" <jonscoresby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fulcrum: 1.12.0.1 -> 2.1.0
Date: Sun, 03 May 2026 04:49:30 +0000
Message-ID: <516032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516032
X-GitHub-Login: jonscoresby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests at `passthru.tests` (`tests.version` passes)
  - [x] Tested basic functionality of all binary files (`Fulcrum`, `FulcrumAdmin`) — verified against a live Bitcoin mainnet node: version string, block headers, script hash queries, and peer management all working correctly
- [ ] Ran `nixpkgs-review` on this PR — Fulcrum has no reverse dependencies in nixpkgs
- [x] Fits [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

#### Description

Version update for Fulcrum.

Changes:
- `rocksdb_7_10` → `rocksdb_9_10`: Fulcrum 2.x uses `ReadOptions::auto_readahead_size`, a field added in RocksDB 8.x. The build fails against 7.10. `rocksdb_9_10` is the closest available pin to the 9.2.1 bundled in upstream's static builds.
- Add `passthru.tests.version` using `testers.testVersion`
- Add `mainProgram = "Fulcrum"` (upstream uses a capital-F binary name)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516032
base-commit: f822e27a67f9c0c069b83b24fe8fc7ff6dad62dc
