From: "desmitry" <desmitry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udiskie: fix flaky keyutils tests
Date: Sat, 14 Nov 2026 09:35:54 +0000
Message-ID: <588046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588046
X-GitHub-Login: desmitry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #576985.

`keyutils.read_key` returned ctypes' `buffer.value`, which stops at the first NUL byte. Keyring contents are a binary array of 32-bit key IDs, so `list_keys()` raised `ValueError: bytes length not a multiple of item size` whenever a random key serial had a zero byte; `test_is_valid` failed intermittently (the Hydra failure in the issue). The second log in the issue (`test_invalidate`, `EKEYREVOKED`) is the kernel reporting a just-invalidated key as revoked before GC removes it.

The patch is from the upstream PR coldfix/udiskie#362. It also fixes the password cache at runtime, not only the tests.

## Things done

- Built on x86_64-linux with sandboxing; all 15 tests pass.
- Reproduced with 150 keys in a process keyring: the old `read_key` failed in 2 of 3 runs, the patched `list_keys` returned every ID each time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588046
base-commit: 1d1abd991bf78e9fff0fe79ba2165dd816b10900
