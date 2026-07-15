From: "mtritz" <mtritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: 4.3.0 -> 4.4.0
Date: Wed, 15 Jul 2026 15:31:39 +0000
Message-ID: <511615.c4982375522@nixpkgs.nixlore.dev>
In-Reply-To: <511615@nixpkgs.nixlore.dev>
References: <511615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511615#issuecomment-4982375522
X-GitHub-Login: mtritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `aarch64-darwin` (Apple M5, macOS 26 Tahoe / Nix 2.x Determinate).

I tested versions 4.3.0 through 4.7.0 to identify the correct target:

| Version | Darwin build | Notes |
|---------|-------------|-------|
| 4.3.0 | ❌ 2 failures | `test_log_debug_config_file_parent_dir_permissions`, `test_is_within_validity_dates` |
| **4.4.0** | ✅ **0 failures** | 1437 passed, 63 skipped, 2 xfailed, 10 errors (asyncio collection errors, pre-existing) |
| 4.5.0 | ❌ ~10 failures | `test_telemetry_async` mock asyncio regressions |
| 4.6.0+ | ❌ | Same asyncio mock regressions, more failures in 4.7.0 |

**4.4.0 is the correct target** — it fixes the two Darwin-specific failures present in 4.3.0 (the `test_log_debug_config_file_parent_dir_permissions` sandbox permission bug and the `test_is_within_validity_dates` CRL fix) without introducing the asyncio mock regressions that appear in 4.5.0+.

The 10 remaining `errors` in 4.4.0 are asyncio fixture collection errors pre-existing in the sandbox (not new failures from this bump).

Build command used:
```
nix build "github:NixOS/nixpkgs/pull/511615/merge#legacyPackages.aarch64-darwin.python3Packages.snowflake-connector-python"
```
