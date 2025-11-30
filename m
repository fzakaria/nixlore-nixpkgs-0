From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyngrok: 7.4.1 -> 7.5.0
Date: Sun, 30 Nov 2025 13:43:53 +0000
Message-ID: <463709.c3592562020@nixpkgs.nixlore.dev>
In-Reply-To: <463709@nixpkgs.nixlore.dev>
References: <463709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463709#issuecomment-3592562020
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463709`
Commit: [`ffada10ddd3f0da4db9db44411b4095f60842dfe`](https://github.com/NixOS/nixpkgs/commit/ffada10ddd3f0da4db9db44411b4095f60842dfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffada10ddd3f0da4db9db44411b4095f60842dfe..pull/463709/head))
Merge: [`d555a5cdccf794cf4c8a8c5bc9b57e4164e9ef17`](https://github.com/NixOS/nixpkgs/commit/d555a5cdccf794cf4c8a8c5bc9b57e4164e9ef17)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19799590335

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.kopf
- python312Packages.kopf.dist

  :white_check_mark: 16 packages built:

- authentik
- home-assistant-component-tests.twilio
- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---

Error logs: `x86_64-linux`

python312Packages.kopf
<pre>examples/09-testing/test_example_09.py s                                 [ 99%]
examples/10-builtins/test_example_10.py s                                [ 99%]
examples/11-filtering-handlers/test_example_11.py s                      [100%]

=================================== FAILURES ===================================
________________________ test_the_only_delay_is_awaited ________________________

timer = &lt;Timer: 0.12107364000002008s (finished)&gt;

    async def test_the_only_delay_is_awaited(timer):
        with timer:
            unslept = await sleep(0.10)
&gt;       assert 0.10 &lt;= timer.seconds &lt; 0.11
E       assert 0.12107364000002008 &lt; 0.11
E        +  where 0.12107364000002008 = &lt;Timer: 0.12107364000002008s (finished)&gt;.seconds

tests/timing/test_sleeping.py:11: AssertionError
=========================== short test summary info ============================
FAILED tests/timing/test_sleeping.py::test_the_only_delay_is_awaited - assert 0.12107364000002008 &lt; 0.11
=========== 1 failed, 6784 passed, 147 skipped in 152.92s (0:02:32) ============</pre>

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- authentik
- home-assistant-component-tests.twilio
- python312Packages.kopf
- python312Packages.kopf.dist
- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.kopf
- python312Packages.kopf.dist
- python313Packages.kopf
- python313Packages.kopf.dist

  :white_check_mark: 12 packages built:

- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---

Error logs: `x86_64-darwin`

python312Packages.kopf
<pre>            for idx, pattern in enumerate(remaining_patterns):
                m = re.search(pattern, message)
                if m:
                    if idx == 0:
                        remaining_patterns[:1] = []
                        break  # out of `remaining_patterns` cycle
                    else:
                        skipped_patterns = remaining_patterns[:idx]
&gt;                       raise AssertionError(f&quot;Several patterns were skipped: {skipped_patterns!r}&quot;)
E                       AssertionError: Several patterns were skipped: [&#x27;Sample tasks are not stopped: (finishing|cancelling) normally; tasks left: \\{&lt;Task&#x27;]

tests/conftest.py:684: AssertionError
------------------------------ Captured log call -------------------------------
DEBUG    root:aiotasks.py:204 Sample tasks are not stopped: cancelling at stopping; tasks left: {&lt;Task cancelling name=&#x27;Task-53576&#x27; coro=&lt;stuck() running at /nix/build/nix-7556-2090900093/source/tests/utilities/aiotasks/test_task_stopping.py:17&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;}
=========================== short test summary info ============================
FAILED tests/utilities/aiotasks/test_scheduler.py::test_empty_scheduler_lifecycle - assert 0.044661750000045686 &lt; 0.01
FAILED tests/utilities/aiotasks/test_task_stopping.py::test_stop_iteratively[True] - AssertionError: Several patterns were skipped: [&#x27;Sample tasks are not stopp...
FAILED tests/utilities/aiotasks/test_task_stopping.py::test_stop_itself_is_cancelled[False] - AssertionError: Several patterns were skipped: [&#x27;Sample tasks are not stopp...
ERROR tests/utilities/aiotasks/test_task_stopping.py::test_stop_itself_is_cancelled[False] - Failed: Unattended asyncio tasks detected: {&lt;Task cancelling name=&#x27;Task-535...
======= 3 failed, 6782 passed, 147 skipped, 1 error in 279.16s (0:04:39) =======</pre>

python313Packages.kopf
<pre>            # 0th does not, then the log message is missing, and we fail the test.
            for idx, pattern in enumerate(remaining_patterns):
                m = re.search(pattern, message)
                if m:
                    if idx == 0:
                        remaining_patterns[:1] = []
                        break  # out of `remaining_patterns` cycle
                    else:
                        skipped_patterns = remaining_patterns[:idx]
&gt;                       raise AssertionError(f&quot;Several patterns were skipped: {skipped_patterns!r}&quot;)
E                       AssertionError: Several patterns were skipped: [&#x27;Sample tasks are not stopped: (finishing|cancelling) normally; tasks left: \\{&lt;Task&#x27;]

tests/conftest.py:684: AssertionError
------------------------------ Captured log call -------------------------------
DEBUG    root:aiotasks.py:204 Sample tasks are not stopped: double-cancelling at stopping; tasks left: {&lt;Task cancelling name=&#x27;Task-53199&#x27; coro=&lt;stuck() running at /nix/build/nix-7556-2090900090/source/tests/utilities/aiotasks/test_task_stopping.py:17&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;}
=========================== short test summary info ============================
FAILED tests/handling/indexing/test_blocking_until_indexed.py::test_reporting_on_resource_readiness[cluster-None] - assert 0.21656354099991404 &lt; 0.2
FAILED tests/utilities/aiotasks/test_task_stopping.py::test_stop_itself_is_cancelled[True] - AssertionError: Several patterns were skipped: [&#x27;Sample tasks are not stopp...
ERROR tests/utilities/aiotasks/test_task_stopping.py::test_stop_itself_is_cancelled[True] - Failed: Unattended asyncio tasks detected: {&lt;Task cancelling name=&#x27;Task-531...
======= 2 failed, 6783 passed, 147 skipped, 1 error in 296.62s (0:04:56) =======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.kopf
- python312Packages.kopf.dist
- python313Packages.kopf
- python313Packages.kopf.dist

  :white_check_mark: 12 packages built:

- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---

Error logs: `aarch64-darwin`

python312Packages.kopf
<pre>                                          settings_via_contextvar):

        def thread_fn():
            event(OBJ1, type=&#x27;type1&#x27;, reason=&#x27;reason1&#x27;, message=&#x27;message1&#x27;)

        awakener(0.7)
        threader(0.3, thread_fn)

        with timer:
            await event_queue.get()

&gt;       assert 0.2 &lt;= timer.seconds &lt;= 0.4
E       assert 0.4539492500000506 &lt;= 0.4
E        +  where 0.4539492500000506 = &lt;Timer: 0.4539492500000506s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:130: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.4121258330000046 &lt;= 0.4
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.4539492500000506 &lt;= 0.4
=========== 2 failed, 6783 passed, 147 skipped in 106.90s (0:01:46) ============</pre>

python313Packages.kopf
<pre>
tests/posting/test_threadsafety.py:130: AssertionError
______________________ test_the_shortest_delay_is_awaited ______________________

timer = &lt;Timer: 0.11246500000004289s (finished)&gt;

    async def test_the_shortest_delay_is_awaited(timer):
        with timer:
            unslept = await sleep([0.10, 0.20])
&gt;       assert 0.10 &lt;= timer.seconds &lt; 0.11
E       assert 0.11246500000004289 &lt; 0.11
E        +  where 0.11246500000004289 = &lt;Timer: 0.11246500000004289s (finished)&gt;.seconds

tests/timing/test_sleeping.py:18: AssertionError
=========================== short test summary info ============================
FAILED tests/observation/test_processing_of_namespaces.py::test_followups_for_addition[MODIFIED] - assert 0.110772666999992 &lt; 0.11
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.4477646670000013 &lt;= 0.4
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.4125267919999942 &lt;= 0.4
FAILED tests/timing/test_sleeping.py::test_the_shortest_delay_is_awaited - assert 0.11246500000004289 &lt; 0.11
=========== 4 failed, 6781 passed, 147 skipped in 102.93s (0:01:42) ============</pre>
