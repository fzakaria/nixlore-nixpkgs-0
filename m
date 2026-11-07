From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Sat, 07 Nov 2026 18:42:11 +0000
Message-ID: <545397.c6711487825@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6711487825
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more force-push, I disabled WIF tests by directory.

I have rebased on master, bumped to 4.8.1 and dropped the asyncio tests as discussed.

Changes since the last push:

- 4.7.1 -> 4.8.1 (since `snowflake-cli` v3.32.1 pins `==4.8.1`)
- Disabled `test/unit/aio` wholesale (upstream
  marks `snowflake.connector.aio` as preview). This removes all per-test aio
  disables, the 3.14 special case and the
  `aioboto3`/`aiohttp`/`anyio`/`pytest-asyncio` check inputs.
- The `test_request_throws_http_exception_*` disables were aio-only (thanks
  @thunze), removed and passing.
- `azure-identity` moved from check inputs into a new `azure` optional
  dependency, matching upstream's `azure` extra.
- Excluded `test/wif` alongside `test/integ`: those are upstream's end-to-end
  [Workload Identity Federation][1] tests run in real cloud pods (`ci/test_wif.sh`),
  previously all skipped anyway.
- New sandbox-only disables for 4.8.1: two network tests in
  `test_storage_client`, and wiremock-jar tests in
  `test_auth_jwt_error_codes.py` / `test_result_batch.py`.

This also unbreaks the connector on master: 4.3.0 currently fails with
`filelock<4,>=3.5 not satisfied by version 4.2.4`; 4.8.1 allows `filelock<5`.

`snowflake-cli` failure below is pre-existing. On master it fails transitively
on the connector's filelock pin; with this PR it gets further and fails at
`click not installed` in the runtime deps check (#543941). I haven't manually
tested snowcli yet, but will address the failure in the snowflake-cli bump.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `4001d96584c7142686db58ce4f4318904e9ba525`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- snowflake-cli

  :white_check_mark: 8 packages built:

- python313Packages.dbt-snowflake
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python314Packages.dbt-snowflake
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy

[1]: https://docs.snowflake.com/en/user-guide/workload-identity-federation
