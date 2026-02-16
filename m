From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tests fail in sandboxed environments due to DefaultBinaryChecker requiring real binaries in PATH
Date: Mon, 16 Feb 2026 10:10:15 +0000
Message-ID: <490987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490987
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Several tests in `src/lib.rs` fail when run in sandboxed build environments (e.g., Nix build sandbox) because `read_config_from_reader` uses `DefaultBinaryChecker` to verify that binaries referenced in test config fixtures actually exist in `$PATH`.

The affected tests all use `binary: firefox` in their YAML config fixtures:

- `test_read_config_from_reader`
- `test_addons_config_parsing`
- `test_config_without_general_section`
- `test_general_config_parsing`
- `test_partial_general_config`

Since `firefox` is not available in sandboxed environments, `find_binary("firefox")` returns `false`, `is_valid_config` filters out the entry, and the assertions on `parsed_config.entries.len()` fail (e.g., expect 1, get 0).

## Suggestion

These tests are testing config *parsing* logic, not binary discovery. They could use a `MockBinaryChecker` (which already exists in the test module for other tests) instead of `DefaultBinaryChecker`, so they don't depend on the host system's PATH.

Alternatively, the test fixtures could reference a binary that's guaranteed to exist in any environment (e.g., `sh` or `true`).

## Workaround

In the [nixpkgs package](https://github.com/NixOS/nixpkgs/pull/490134), we work around this by creating a stub `firefox` binary in `$TMPDIR` and adding it to `$PATH` during `preCheck`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490987
