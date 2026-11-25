From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.redis: 8.1.0 -> 8.2.0
Date: Wed, 25 Nov 2026 18:31:04 +0000
Message-ID: <592210.c7171015294@nixpkgs.nixlore.dev>
In-Reply-To: <592210@nixpkgs.nixlore.dev>
References: <592210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592210#issuecomment-7171015294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592210 --package python3Packages.fakeredis --package python3Packages.redis --package python3Packages.valkey --package python3Packages.redis.tests`
Commit: `423931df5a9ddd585e13e8a639d4612e1ffbb89f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.redis.tests.pytest

  :white_check_mark: 3 packages built:

- python3Packages.fakeredis
- python3Packages.redis
- python3Packages.valkey

---

python3Packages.redis.tests.pytest
<pre>tests/test_asyncio/test_connection_pool.py::TestHealthCheck::test_health_check_runs[single]
  /build/source/redis/asyncio/client.py:861: ResourceWarning: Unclosed client session &lt;redis.asyncio.client.Pipeline(&lt;redis.asyncio.connection.ConnectionPool(&lt;redis.asyncio.connection.Connection(host=localhost,port=6379,db=0,maint_notifications_pool_handler=&lt;redis.asyncio.maint_notifications.AsyncMaintNotificationsPoolHandler object at 0x7ffff14f5ad0&gt;,maint_notifications_config=MaintNotificationsConfig(enabled=auto, proactive_reconnect=True, relaxed_timeout=10, endpoint_type=None, event_dispatcher=None),orig_host_address=localhost,orig_socket_timeout=5,orig_socket_connect_timeout=5)&gt;)&gt;)&gt;
    _warn(f&quot;Unclosed client session {self!r}&quot;, ResourceWarning, source=self)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_asyncio/test_pipeline.py::TestPipeline::test_unwatch[single] - redis.exceptions.WatchError: A TimeoutError occurred while watching one or ...
ERROR tests/test_asyncio/test_pipeline.py::TestPipeline::test_unwatch[single] - redis.exceptions.TimeoutError: Timeout reading from localhost:6379
=========================== warnings summary (final) ===========================
../../nix/store/9wn3zff3yfd7sz6yf3pcbpi041w5psl0-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:2234
  /nix/store/9wn3zff3yfd7sz6yf3pcbpi041w5psl0-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:2234: PytestConfigWarning: Failed to import filter module &#x27;coverage&#x27;: ignore:sys.monitoring isn&#x27;t available:coverage.exceptions.CoverageWarning
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
= 1 failed, 912 passed, 274 skipped, 8187 deselected, 1224 warnings, 1 error in 49.73s =
/build/source/redis/asyncio/client.py:861: ResourceWarning: Unclosed client session &lt;redis.asyncio.client.Redis(&lt;redis.asyncio.connection.ConnectionPool(&lt;redis.asyncio.connection.Connection(host=localhost,port=6379,db=0,maint_notifications_pool_handler=&lt;redis.asyncio.maint_notifications.AsyncMaintNotificationsPoolHandler object at 0x7ffdec313f50&gt;,maint_notifications_config=MaintNotificationsConfig(enabled=auto, proactive_reconnect=True, relaxed_timeout=10, endpoint_type=None, event_dispatcher=None),orig_host_address=localhost,orig_socket_timeout=5,orig_socket_connect_timeout=5)&gt;)&gt;)&gt;
  _warn(f&quot;Unclosed client session {self!r}&quot;, ResourceWarning, source=self)
ResourceWarning: Enable tracemalloc to get the object allocation traceback</pre>
