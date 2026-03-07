From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 07 Mar 2026 15:57:24 +0000
Message-ID: <493089.r3908951214@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#pullrequestreview-3908951214
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493089](https://github.com/NixOS/nixpkgs/pull/493089)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493089`
Commit: [`0e13383d473c8c30a4a69855ad01eb6cc5dbc7e7`](https://github.com/NixOS/nixpkgs/commit/0e13383d473c8c30a4a69855ad01eb6cc5dbc7e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e13383d473c8c30a4a69855ad01eb6cc5dbc7e7..pull/493089/head))
Merge: [`37659686491304f242f350d3cb2dc9b015aff97e`](https://github.com/NixOS/nixpkgs/commit/37659686491304f242f350d3cb2dc9b015aff97e)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22801509685

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist

---

Error logs: `x86_64-darwin`

python313Packages.synchronicity
<pre>    async def test_async(synchronizer):
        sleep_cb = synchronizer.create_callback(sleep_async)
        t0 = time.time()
        coros = [sleep_cb(200), sleep_cb(300), sleep_cb(300), sleep_cb(300)]
        rets = await asyncio.gather(*coros)
        assert rets == [200, 300, 300, 300]
&gt;       assert 0.3 &lt;= time.time() - t0 &lt;= 0.5
E       assert (1772896681.538681 - 1772896680.9611719) &lt;= 0.5
E        +  where 1772896681.538681 = &lt;built-in function time&gt;()
E        +    where &lt;built-in function time&gt; = time.time

test/callback_test.py:33: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  asyncio:base_events.py:2045 Executing &lt;Task finished name=&#x27;Task-95&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009223/source/test/callback_test.py:11&gt; result=200 created at /nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/lib/python3.13/asyncio/tasks.py:748&gt; took 0.342 seconds
WARNING  asyncio:base_events.py:2045 Executing &lt;Task finished name=&#x27;Task-96&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009223/source/test/callback_test.py:11&gt; result=300 created at /nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/lib/python3.13/asyncio/tasks.py:748&gt; took 0.402 seconds
WARNING  asyncio:base_events.py:2045 Executing &lt;Task finished name=&#x27;Task-97&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009223/source/test/callback_test.py:11&gt; result=300 created at /nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/lib/python3.13/asyncio/tasks.py:748&gt; took 0.402 seconds
WARNING  asyncio:base_events.py:2045 Executing &lt;Task finished name=&#x27;Task-98&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009223/source/test/callback_test.py:11&gt; result=300 created at /nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/lib/python3.13/asyncio/tasks.py:748&gt; took 0.402 seconds
=========================== short test summary info ============================
FAILED test/callback_test.py::test_async - assert (1772896681.538681 - 1772896680.9611719) &lt;= 0.5
====== 1 failed, 162 passed, 3 skipped, 3 deselected in 109.31s (0:01:49) ======</pre>

python314Packages.synchronicity
<pre>    async def test_async(synchronizer):
        sleep_cb = synchronizer.create_callback(sleep_async)
        t0 = time.time()
        coros = [sleep_cb(200), sleep_cb(300), sleep_cb(300), sleep_cb(300)]
        rets = await asyncio.gather(*coros)
        assert rets == [200, 300, 300, 300]
&gt;       assert 0.3 &lt;= time.time() - t0 &lt;= 0.5
E       assert (1772896681.634326 - 1772896681.029115) &lt;= 0.5
E        +  where 1772896681.634326 = &lt;built-in function time&gt;()
E        +    where &lt;built-in function time&gt; = time.time

test/callback_test.py:33: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  asyncio:base_events.py:2041 Executing &lt;Task finished name=&#x27;Task-97&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009224/source/test/callback_test.py:11&gt; result=200 created at /nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/python3.14/asyncio/tasks.py:732&gt; took 0.214 seconds
WARNING  asyncio:base_events.py:2041 Executing &lt;Task finished name=&#x27;Task-95&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009224/source/test/callback_test.py:11&gt; result=300 created at /nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/python3.14/asyncio/tasks.py:732&gt; took 0.438 seconds
WARNING  asyncio:base_events.py:2041 Executing &lt;Task finished name=&#x27;Task-96&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009224/source/test/callback_test.py:11&gt; result=300 created at /nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/python3.14/asyncio/tasks.py:732&gt; took 0.439 seconds
WARNING  asyncio:base_events.py:2041 Executing &lt;Task finished name=&#x27;Task-98&#x27; coro=&lt;sleep_async() done, defined at /nix/build/nix-18634-3338009224/source/test/callback_test.py:11&gt; result=300 created at /nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/python3.14/asyncio/tasks.py:732&gt; took 0.440 seconds
=========================== short test summary info ============================
FAILED test/callback_test.py::test_async - assert (1772896681.634326 - 1772896681.029115) &lt;= 0.5
====== 1 failed, 158 passed, 7 skipped, 3 deselected in 107.06s (0:01:47) ======</pre>
