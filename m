From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restate: cargoHash produces different hashes on each build
Date: Thu, 28 May 2026 03:12:52 +0000
Message-ID: <525097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525097
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Problem

cargoHash produces different hashes on each build for restate package.

## Error

```
error: hash mismatch in fixed-output derivation '/nix/store/jzaw2z3hf0cvdhxwwwf6j90gwg7qvsa5-restate-1.6.2-vendor-staging.drv':
         specified: sha256-LfLqScEqBJK9s+xRg2Ah1OnBEDQjXQ9LgJGusmxEDfk=
            got:    sha256-VrxoxygLkw+77ORgFnFmIVY4CRVgWevWkiFcYxiPkpw=
```

## Cause

restate has git dependencies with submodules. nix-prefetch-git --fetch-submodules fetches them non-deterministically, causing hash mismatches.

## Git Dependencies

- base62-2.2.3
- raft-0.7.0, raft-proto-0.7.0
- rdkafka-0.38.0, rdkafka-sys-4.9.0+2.12.1
- restate-web-ui-0.1.49
- rust-librocksdb-sys-0.41.0+10.9.1, rust-rocksdb-0.45.0
- sasl2-sys-0.1.22+2.1.28

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525097
