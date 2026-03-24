From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kopf: fix build
Date: Tue, 24 Mar 2026 18:33:07 +0000
Message-ID: <502893.c4120512787@nixpkgs.nixlore.dev>
In-Reply-To: <502893@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893#issuecomment-4120512787
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [Hydra](https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.kopf.aarch64-darwin/all), the failing tests seem to be flaky because they are time-dependent.

## `nixpkgs-review` result for [#502893](https://github.com/NixOS/nixpkgs/pull/502893)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502893`
Commit: [`61b8e1f963294ec35e21ac15d30bd390fe2f445e`](https://github.com/NixOS/nixpkgs/commit/61b8e1f963294ec35e21ac15d30bd390fe2f445e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61b8e1f963294ec35e21ac15d30bd390fe2f445e..pull/502893/head))
Merge: [`c3851ad5ba85784ed1bb783d7c1cf2ac5706e1ed`](https://github.com/NixOS/nixpkgs/commit/c3851ad5ba85784ed1bb783d7c1cf2ac5706e1ed)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23496592485

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---

Error logs: `x86_64-darwin`

python313Packages.kopf
<pre>        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            event(OBJ1, type=&#x27;type1&#x27;, reason=&#x27;reason1&#x27;, message=&#x27;message1&#x27;)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.3473593329999858 &lt; 0.3
E        +  where 0.3473593329999858 = &lt;Chronometer: 0.3473593329999858s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:137: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.3296463339999036 &lt; 0.3
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.3473593329999858 &lt; 0.3
=========== 2 failed, 6811 passed, 136 skipped in 156.14s (0:02:36) ============</pre>

python314Packages.kopf
<pre>        loop = asyncio.get_running_loop()
        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            event(OBJ1, type=&#x27;type1&#x27;, reason=&#x27;reason1&#x27;, message=&#x27;message1&#x27;)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.32303045799994834 &lt; 0.3
E        +  where 0.32303045799994834 = &lt;Chronometer: 0.32303045799994834s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:137: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.32303045799994834 &lt; 0.3
=========== 1 failed, 6812 passed, 136 skipped in 437.83s (0:07:17) ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.kopf
- python314Packages.kopf.dist

  :white_check_mark: 2 packages built:

- python313Packages.kopf
- python313Packages.kopf.dist

---

Error logs: `aarch64-darwin`

python314Packages.kopf
<pre>        loop = asyncio.get_running_loop()
        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            asyncio.run_coroutine_threadsafe(event_queue.put(object()), loop=loop)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.30110616700000037 &lt; 0.3
E        +  where 0.30110616700000037 = &lt;Chronometer: 0.30110616700000037s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:117: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.30110616700000037 &lt; 0.3
=========== 1 failed, 6812 passed, 136 skipped in 183.42s (0:03:03) ============</pre>
