From: "stfl" <stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mcp-nixos: test_read_text_file is non-deterministic on Linux (disabled only on Darwin, #527159)
Date: Tue, 07 Jul 2026 08:57:38 +0000
Message-ID: <539204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539204
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`mcp-nixos` (currently `2.4.3`, `pkgs/by-name/mc/mcp-nixos/package.nix`) runs `tests/test_store.py::TestStoreReadTextFile::test_read_text_file` during `pytestCheckPhase` on Linux. This test is **non-deterministic** and fails whenever the store path it happens to pick contains a text file whose contents include the literal substring `Error`.

#527159 (backported in #530152) already recognised this test as unreliable and disabled it — but only on Darwin:
```nix
disabledTests = [
  # Requires network access
  "test_valid_channel"
]
++ lib.optionals stdenv.hostPlatform.isDarwin [
  "test_read_text_file"
];
```
On Linux the test still runs, and it fails for the same class of reason it was disabled on Darwin.

### Why the test is fragile

The test does not use a fixture; it reaches into the real `/nix/store` and asserts on the *content* of an arbitrary, unrelated file:

- `_pick_real_store_dir()` returns the **first** entry of `os.listdir("/nix/store")` that is a non-symlink directory. `os.listdir` order is filesystem/closure dependent, so which store path is chosen varies.
- `_find_text_file_in_dir()` walks that dir and returns the first small (<64 KiB) UTF‑8 text file.
- `test_read_text_file()` reads it and asserts:

  ```python
  result = await _store_read(text_file, 2000)
  assert "Error" not in result
  ```
Because the assertion is over the *content* of whatever unrelated file was picked, any package whose e.g. `METADATA`/README mentions "Error" trips it. In my build the picked file was `annotated-types`' `METADATA` (a transitive dependency via `pydantic`/`fastmcp`), whose prose contains the word.

Hydra passes only because, for the closure it built, `os.listdir` happened to surface a different first file.

### Steps to reproduce
```
nix build nixpkgs#mcp-nixos
```
on `x86_64-linux` with a closure where the first-listed store dir contains a text file mentioning "Error".

### Relevant log output
```
=================================== FAILURES ===================================
__________________ TestStoreReadTextFile.test_read_text_file ___________________
...
        result = await _store_read(text_file, 2000)
>       assert "Error" not in result
E       AssertionError: assert 'Error' not in 'File: /nix/... downstream!'
E         'Error' is contained here:
E           File: /nix/store/…-python3.13-annotated-types-0.7.0/…/annotated_types-0.7.0.dist-info/METADATA
E           Size: 14.7 KB
E           ...
tests/test_store.py:264: AssertionError
========== 1 failed, 282 passed, 1 deselected in 2.69s ==========
```
### Suggested fix

Short term (nixpkgs): drop the `isDarwin` guard so the disable applies on all platforms, since the test is fragile everywhere:
```nix
disabledTests = [
  # Requires network access
  "test_valid_channel"
  # Non-deterministic: asserts on the content of an arbitrary /nix/store text
  # file; fails whenever the picked file mentions "Error" (see #527159).
  "test_read_text_file"
];
```
Proper fix (upstream `utensils/mcp-nixos`): the test should read a controlled fixture instead of asserting on the content of an arbitrary, unrelated store path.

### Notes

- Related: #527159 (Darwin-only disable), #530152 (26.05 backport).
- Maintainer: @amadejkastelic

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539204
