From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mountpoint-s3: 1.17.0 -> 1.22.3
Date: Tue, 19 May 2026 11:59:01 +0000
Message-ID: <521911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521911
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Bumps `mountpoint-s3` from 1.17.0 to 1.22.3. Release notes: https://github.com/awslabs/mountpoint-s3/blob/v1.22.3/CHANGELOG.md

The auto-update bot has been trying (and failing) to land this since 1.18.0. Each weekly attempt is visible at https://nixpkgs-update-logs.nix-community.org/mountpoint-s3/. The failures are two new tests + a doctest added upstream that construct a real ``S3CrtClient``, which needs a TLS trust store the Nix sandbox does not provide (``AWS_IO_TLS_ERROR_DEFAULT_TRUST_STORE_NOT_FOUND``).

This PR:
- bumps the version and refreshes ``src.hash`` and ``cargoHash``
- skips the two new mock tests (``test_lookup_throttled_mock::both_list_and_head``, ``test_read_unhandled_error_mock``) in the same style as the existing skip list
- sets ``cargoTestFlags`` to exclude doctests, since the second doctest in ``mountpoint-s3-client/src/lib.rs`` now also constructs an ``S3CrtClient``

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (``mount-s3``, ``mount-s3-log-analyzer``, ``file-system-benchmarks`` produced and dynamically linked correctly)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521911
base-commit: 6b67fbc351a99acd417889783daa2368236a5874
