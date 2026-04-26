From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioboto3: fix build
Date: Sun, 26 Apr 2026 12:06:58 +0000
Message-ID: <513680.c4321984148@nixpkgs.nixlore.dev>
In-Reply-To: <513680@nixpkgs.nixlore.dev>
References: <513680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513680#issuecomment-4321984148
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513680`
Commit: `bba77e69fc1642c39698af393c4e379cfe26cf8e`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-connector-python.dist
- python313Packages.snowflake-core
- python313Packages.snowflake-core.dist
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-sqlalchemy.dist
- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 35 packages built:

- ha-mcp
- ha-mcp.dist
- instawow
- instawow.dist
- mcp-nixos
- mcp-nixos.dist
- nixpkgs-manual
- oterm
- oterm.dist
- python313Packages.aioboto3
- python313Packages.aioboto3.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.karton-asciimagic
- python313Packages.karton-asciimagic.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-core
- python313Packages.karton-core.dist
- python313Packages.karton-dashboard
- python313Packages.karton-dashboard.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

---

Error logs: `x86_64-linux`

python313Packages.snowflake-connector-python
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [32] test/conftest.py:153: Skipping auth test in current environment
SKIPPED [1] test/auth/test_external_browser.py:57: SNOW-2007651 Adding custom browser timeout
SKIPPED [1] test/auth/test_external_browser.py:76: SNOW-2007651 Adding custom browser timeout
SKIPPED [1] test/auth/test_okta.py:45: SNOW-1852279 implement error handling for invalid URL
SKIPPED [1] test/unit/aio/test_mfa_no_cache_async.py:29: Required test env is Mac/Win with no pre-installed keyring packageand available delete_temporary_credential.
SKIPPED [1] test/unit/aio/test_put_get_async.py:26: unconditional skip
SKIPPED [1] test/unit/aio/test_gcs_client_async.py:124: This behavior has changed in the move from SDKs
SKIPPED [1] test/unit/test_configmanager.py:597: Windows specific test
SKIPPED [1] test/unit/test_gcs_client.py:153: This behavior has changed in the move from SDKs
SKIPPED [1] test/unit/test_mfa_no_cache.py:25: Required test env is Mac/Win with no pre-installed keyring packageand available delete_temporary_credential.
SKIPPED [6] test/conftest.py:157: Skipping WIF test in current environment
XFAIL test/unit/test_dependencies.py::test_cryptography_deprecated - Deprecation warning is expected to fail the test
XFAIL test/unit/aio/test_auth_async.py::test_auth_password_change - SNOW-1707210: password_callback callback not implemented
FAILED test/unit/test_crl.py::test_is_within_validity_dates[timedelta_before4-timedelta_after4-True] - assert False is True
===== 1 failed, 1468 passed, 47 skipped, 2 xfailed, 245 warnings in 58.45s =====</pre>

Note: "snowflake-cli" is already broken in `master` since "aioboto3" does not build. It may not be fixing it, but is fixing other packages (which are broken too). I have no context of `snowflake-cli`.
