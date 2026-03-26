From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kopf: fix build
Date: Thu, 26 Mar 2026 21:47:46 +0000
Message-ID: <502893.c4138467776@nixpkgs.nixlore.dev>
In-Reply-To: <502893@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893#issuecomment-4138467776
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502893](https://github.com/NixOS/nixpkgs/pull/502893)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502893`
Commit: [`c85c6a5776021f7d83ed4967747d0a938beeafe8`](https://github.com/NixOS/nixpkgs/commit/c85c6a5776021f7d83ed4967747d0a938beeafe8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c85c6a5776021f7d83ed4967747d0a938beeafe8..pull/502893/head))
Merge: [`3abf554fb0535cc78eb94e81bdafd5d78379fd52`](https://github.com/NixOS/nixpkgs/commit/3abf554fb0535cc78eb94e81bdafd5d78379fd52)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23616875126

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kopf
- python314Packages.kopf.dist

  :white_check_mark: 4 packages built:

- python313Packages.kmock
- python313Packages.kmock.dist
- python314Packages.kmock
- python314Packages.kmock.dist

---

Error logs: `x86_64-darwin`

python313Packages.kopf
<pre>        loop = asyncio.get_running_loop()
        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            event_queue.put_nowait(object())

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.5 &lt;= chronometer.seconds &lt; 0.6
E       assert 0.634314749999703 &lt; 0.6
E        +  where 0.634314749999703 = &lt;Chronometer: 0.634314749999703s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:98: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_nonthreadsafe_indeed_fails - assert 0.634314749999703 &lt; 0.6
==== 1 failed, 6938 passed, 220 skipped, 1 deselected in 154.63s (0:02:34) =====</pre>

python314Packages.kopf
<pre>        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            event(OBJ1, type=&#x27;type1&#x27;, reason=&#x27;reason1&#x27;, message=&#x27;message1&#x27;)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.3241977080001561 &lt; 0.3
E        +  where 0.3241977080001561 = &lt;Chronometer: 0.3241977080001561s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:137: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.3184060829998998 &lt; 0.3
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.3241977080001561 &lt; 0.3
==== 2 failed, 6937 passed, 220 skipped, 1 deselected in 351.67s (0:05:51) =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.kopf
- python314Packages.kopf.dist

  :white_check_mark: 6 packages built:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist

---

Error logs: `aarch64-darwin`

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
E       assert 0.32818595800017647 &lt; 0.3
E        +  where 0.32818595800017647 = &lt;Chronometer: 0.32818595800017647s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:137: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.32818595800017647 &lt; 0.3
==== 1 failed, 6938 passed, 220 skipped, 1 deselected in 215.99s (0:03:35) =====</pre>
