From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytimeparse: 1.1.9 -> 1.1.10
Date: Wed, 11 Nov 2026 00:39:15 +0000
Message-ID: <586492.c6783407239@nixpkgs.nixlore.dev>
In-Reply-To: <586492@nixpkgs.nixlore.dev>
References: <586492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586492#issuecomment-6783407239
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586492`
Commit: `3c55607b0848184ccf4a71b84b75fb1f69f196c1`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

  ✅ 31 packages built:

- python313Packages.agate
- python313Packages.agate-dbf
- dataclass-wizard
- python313Packages.pytimeparse
- python313Packages.agate-sql
- python313Packages.dataclass-wizard
- python314Packages.agate
- python314Packages.agate-dbf
- python313Packages.todoist-api-python
- python314Packages.agate-sql
- python314Packages.agate-excel
- python314Packages.dbt-common
- python314Packages.dbt-adapters
- python313Packages.yardstick
- csvkit
- python313Packages.agate-excel
- python314Packages.dbt-core
- python314Packages.pytimeparse
- python314Packages.dataclass-wizard
- python314Packages.todoist-api-python
- python314Packages.yardstick
- dbt
- python314Packages.dbt-postgres
- python314Packages.dbt-redshift
- python314Packages.dbt-bigquery
- python313Packages.presenterm-export
- tests.home-assistant-components.todoist
- python314Packages.presenterm-export
- python314Packages.dbt-snowflake
- vunnel
- powerdns-admin

---

python313Packages.dbt-common
<pre>        if force_warn_or_error_handling or (
            self.require_warn_or_error_handling and msg.info.level == &quot;warn&quot;
        ):
            if self.warn_error or self.warn_error_options.errors(e):
                # This has the potential to create an infinite loop if the handling of the raised
                # EventCompilationError fires an event as a warning instead of an error.
&gt;               raise EventCompilationError(e.message(), node)
E               dbt_common.exceptions.events.EventCompilationError: Compilation Error
E                 [WARNING]: The key &#x27;my_meta_key&#x27; was not found using config.get(&#x27;my_meta_key&#x27;), but was detected as a custom config under &#x27;meta&#x27;. Please use config.meta_get(&#x27;my_meta_key&#x27;) or config.meta_require(&#x27;my_meta_key&#x27;) instead of config.get(&#x27;my_meta_key&#x27;) to access the custom config value if intended.

dbt_common/events/event_manager.py:82: EventCompilationError
=============================== warnings summary ===============================
tests/unit/test_executor.py:16: 24 warnings
  /build/source/tests/unit/test_executor.py:16: PytestCollectionWarning: cannot collect test class &#x27;TestConfig&#x27; because it has a __init__ constructor (from: tests/unit/test_executor.py)
    class TestConfig:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_model_config.py::test_get_from_meta - dbt_common.exceptions.events.EventCompilationError: Compilation Error
============ 1 failed, 256 passed, 2 skipped, 24 warnings in 7.20s =============</pre>
