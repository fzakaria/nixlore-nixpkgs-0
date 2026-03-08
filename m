From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 05:19:08 +0000
Message-ID: <497817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Remove gzip compression from the `buildBazelPackage` deps tarball (`.tar.gz` → `.tar`)
- The gzip compression is unnecessary since the tarball is a fixed-output derivation that is never transferred over the network, and removing it speeds up both fetch and build phases
- More importantly, gzipping circumvents the scanner that checks for `/nix/store` paths in fixed-output derivation outputs, violating that invariant (see https://github.com/NixOS/nixpkgs/pull/495323#issuecomment-4006358010)
- Update all deps hashes for packages using `buildBazelPackage`
- Fix `verible` which had a `/nix/store` reference in `rules_shell~~sh_configure~local_config_shell` that was previously hidden by gzip

## Packages updated

| Package | Hash type | Status |
|---|---|---|
| `protoc-gen-js` | single | updated |
| `mozc` | single | updated |
| `fcitx5-mozc` | single | updated |
| `bant` | x86_64-linux | updated |
| `perf_data_converter` | x86_64-linux | updated |
| `verible` | x86_64-linux | updated (+ store path fix) |
| `envoy` | x86_64-linux | updated |
| `tensorflow-probability` | single | updated |
| `tensorflow-lite` | — | skipped (broken) |
| `tensorflow` | — | skipped (broken) |
| `jaxlib` | — | skipped (broken) |

## Still needed

- aarch64-linux and aarch64-darwin hashes need to be updated on those platforms for: `bant`, `perf_data_converter`, `verible`, `envoy`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497817
base-commit: d34c41c50d9f5bf092772cc8ebb130a8780d6a28
