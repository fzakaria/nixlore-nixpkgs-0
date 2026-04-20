From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: fix build issue
Date: Mon, 20 Apr 2026 22:10:34 +0000
Message-ID: <511862.c4284601472@nixpkgs.nixlore.dev>
In-Reply-To: <511862@nixpkgs.nixlore.dev>
References: <511862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511862#issuecomment-4284601472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511862`
Commit: `e56f53769f4f524a05c91c84cf431ee8e2a74921`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python314Packages.crewai
- python314Packages.crewai.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python314Packages.crewai
- python314Packages.crewai.dist

---

Error logs: `x86_64-linux`

crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_missing_module
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:26: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;nonexistent_module_xyz&quot;, purpose=&quot;testing missing module&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-jswmj7t6&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-rz6cc0pe&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_checkpoint_cli.py::TestPruneSqlite::test_older_than - assert 0 &gt;= 1
========== 1 failed, 2191 passed, 28 skipped, 1758 warnings in 42.07s ==========</pre>

python314Packages.crewai
<pre>lib/crewai/tests/test_flow_default_override.py::test_default_value_override
lib/crewai/tests/test_flow_default_override.py::test_multi_step_default_override
lib/crewai/tests/test_flow_default_override.py::test_multi_step_default_override
lib/crewai/tests/test_flow_default_override.py::test_multi_step_default_override
lib/crewai/tests/test_flow_persistence.py::test_persistence_with_base_model
  /nix/store/4cjfhhpmgld0cqcx9iac79fzchimlxm3-python3.14-crewai-1.14.2/lib/python3.14/site-packages/crewai/flow/persistence/decorators.py:199: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(method):

../../../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:475
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-sdm83kfx&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:429
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-68wxrokg&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_checkpoint_cli.py::TestPruneSqlite::test_older_than - assert 0 &gt;= 1
========== 1 failed, 2191 passed, 28 skipped, 2946 warnings in 41.69s ==========</pre>

---

Error logs: `aarch64-linux`

crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

lib/crewai/tests/memory/test_unified_memory.py::test_composite_score_custom_config
  /build/source/lib/crewai/tests/memory/test_unified_memory.py:569: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    created_at=datetime.utcnow(),

../../../../nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-c43bsevc&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-2dne7rdr&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_checkpoint_cli.py::TestPruneSqlite::test_older_than - assert 0 &gt;= 1
========== 1 failed, 2191 passed, 28 skipped, 1272 warnings in 32.55s ==========</pre>

python314Packages.crewai
<pre>lib/crewai/tests/test_human_feedback_decorator.py::TestAsyncSupport::test_async_method_detection
  /build/source/lib/crewai/tests/test_human_feedback_decorator.py:211: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    assert asyncio.iscoroutinefunction(async_method)

lib/crewai/tests/test_human_feedback_decorator.py::TestAsyncSupport::test_sync_method_remains_sync
  /build/source/lib/crewai/tests/test_human_feedback_decorator.py:220: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    assert not asyncio.iscoroutinefunction(sync_method)

../../../../nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:475
  /nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-7xqiex0k&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:429
  /nix/store/0mg9jw8ysmmn6iz5ib4ypfw9q6d4cn09-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-soqdnera&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_checkpoint_cli.py::TestPruneSqlite::test_older_than - assert 0 &gt;= 1
========== 1 failed, 2191 passed, 28 skipped, 2412 warnings in 30.98s ==========</pre>
