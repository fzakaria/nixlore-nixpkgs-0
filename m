From: "perfectra1n" <perfectra1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: 4.3.0 -> 4.4.0
Date: Mon, 20 Jul 2026 18:50:12 +0000
Message-ID: <511615.c5025963092@nixpkgs.nixlore.dev>
In-Reply-To: <511615@nixpkgs.nixlore.dev>
References: <511615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511615#issuecomment-5025963092
X-GitHub-Login: perfectra1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `x86_64-linux` with python 3.14.6 (the current default python3), same merge-ref methodology as the comment above.

Now that `python3` defaults to 3.14, this PR is a build fix rather than a routine bump: 4.3.0 on current master fails its check phase (`1 failed, 1414 passed, 24 errors`, the failure being `test_log_debug_config_file_parent_dir_permissions` that 4.4.0 fixes).

However, **4.4.0 alone is still red on x86_64-linux**:
```
nix build "github:NixOS/nixpkgs/pull/511615/merge#legacyPackages.x86_64-linux.python3Packages.snowflake-connector-python"
...
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread 'MainThread'.
ERROR test/unit/aio/test_secondary_roles_async.py - Failed: 'anyio' not found in `markers` configuration option
==== 1443 passed, 47 skipped, 2 xfailed, 246 warnings, 48 errors in 34.07s =====
```
These are the same asyncio collection errors dismissed as pre-existing in the darwin report, but on linux they fail the build. Root cause: the `test/unit/aio` files call `asyncio.get_event_loop()` at pytest collection time. On python <= 3.13 that emitted a DeprecationWarning and created a loop implicitly; 3.14 escalated it to a `RuntimeError`, turning every aio test module into a collection error. Presumably the darwin run tolerated them because pytest exited zero there; here it doesn't.

Adding the aio tests to `disabledTestPaths` makes 4.4.0 build cleanly:
```
nix build --impure --expr 'let pkgs = (builtins.getFlake "github:NixOS/nixpkgs/pull/511615/merge").legacyPackages.x86_64-linux; in pkgs.python3Packages.snowflake-connector-python.overridePythonAttrs (o: { disabledTestPaths = (o.disabledTestPaths or []) ++ [ "test/unit/aio" ]; })'
```
So the complete change for this PR is the 4.4.0 bump plus:
```nix
disabledTestPaths = [
  ...
  # asyncio.get_event_loop() at collection time raises RuntimeError on python >= 3.14
  "test/unit/aio"
];
```
I can confirm the darwin finding that 4.4.0 is the right target: 4.5.0+ introduce new asyncio mock regressions (`test_telemetry_async` and friends), so bumping further doesn't help.

Since this is an r-ryantm branch, a committer would need to push the `disabledTestPaths` addition, or I'm happy to open a superseding PR with both changes if that is easier.

One heads-up for anyone landing here from a broken `snowflake-cli`: once the connector builds, snowflake-cli 3.13.1 fails 11 of its own tests against current typer/click/pydantic. That's an independent issue, filed as #543941.
