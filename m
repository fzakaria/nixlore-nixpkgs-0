From: "SebastianWendel" <SebastianWendel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgadmin4: 9.14 breaks at runtime with psycopg 3.3.5 (_py_codecs is now a tuple)
Date: Sat, 10 Oct 2026 13:55:36 +0000
Message-ID: <572497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572497
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pgadmin4` (9.14, the version currently on `master`) is incompatible with `psycopg` 3.3.5, and the failure is **not** limited to the test suite — it is a runtime break.

pgAdmin's psycopg3 driver runs a module-level monkeypatch (`configure_driver_encodings()`) that mutates psycopg's private encoding tables, and it assumes the pre-3.3.5 layout. psycopg 3.3.5 changed `psycopg._encodings._py_codecs` from a `{PG_NAME: python_codec}` dict into a tuple of `((aliases...), codec)` groups, and moved the lookup dict to `psycopg._encodings.py_codecs` (bytes, upper-cased keys).

pgAdmin 9.14's `web/pgadmin/utils/driver/psycopg3/encoding.py` still does `psycopg._encodings._py_codecs[key] = ...` plus `.items()` / `.get()` on it. `configure_driver_encodings()` is invoked at the top level of `web/pgadmin/utils/driver/psycopg3/cursor.py`, i.e. whenever pgAdmin imports its psycopg3 driver (the SQL-editor / server-connection path), so it aborts with:

```
File ".../pgadmin/utils/driver/psycopg3/encoding.py", line 64, in configure_driver_encodings
    psycopg._encodings._py_codecs[key] = python_encoding
TypeError: 'tuple' object does not support item assignment
```

`installCheckPhase` exercises this same import, so the derivation fails to build — but because the import also runs in a deployed pgAdmin, a build that merely skipped the tests would still be broken at runtime.

### Steps To Reproduce

```
nix build nixpkgs#pgadmin4   # on current master: pgadmin 9.14, psycopg 3.3.5
```

Fails in `installCheckPhase` with the traceback above.

### Expected behavior

`pgadmin4` builds, and its psycopg3 driver imports cleanly against `psycopg` >= 3.3.5.

### Fix

Already fixed upstream in pgAdmin commit `bd7cde585` (pgadmin-org/pgadmin4#10370), first released in `REL-9_15`. It rewrites `get_encoding()` and `configure_driver_encodings()` to operate on the new bytes-keyed `py_codecs` dict instead of `_py_codecs`.

The open version bumps #569309 (9.14 -> 9.18) and #533864 (9.14 -> 9.16) therefore both resolve this; #569309 is mergeable and approved. No separate patch is needed once either lands — this issue is mainly to document the root cause and that it is a runtime break, not just a failing test.

### Metadata

- nixpkgs: `master` (reproduced at rev `e7439b6b14ad3cc35d05608ebca9bce01a25f5f8`)
- `pgadmin4`: 9.14
- `python3Packages.psycopg`: 3.3.5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572497
