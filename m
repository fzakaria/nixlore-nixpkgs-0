From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 03 Mar 2026 14:31:56 +0000
Message-ID: <493089.r3882981614@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#pullrequestreview-3882981614
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493089](https://github.com/NixOS/nixpkgs/pull/493089)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493089`
Commit: [`13c883b876fa1a460321e296e7331ba48fb2c6cb`](https://github.com/NixOS/nixpkgs/commit/13c883b876fa1a460321e296e7331ba48fb2c6cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13c883b876fa1a460321e296e7331ba48fb2c6cb..pull/493089/head))
Merge: [`c3087888412019fe2f0ff6899bf3d01218e2e7a3`](https://github.com/NixOS/nixpkgs/commit/c3087888412019fe2f0ff6899bf3d01218e2e7a3)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22624973037

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist

  :white_check_mark: 4 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist

  :white_check_mark: 4 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist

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
<pre>
synchronizer = &lt;synchronicity.synchronizer.Synchronizer object at 0x10ed328a0&gt;

    @pytest.mark.asyncio
    async def test_blocking(synchronizer):
        sleep_cb = synchronizer.create_callback(sleep)
        t0 = time.time()
        coros = [sleep_cb(200), sleep_cb(300), sleep_cb(300), sleep_cb(300)]
        rets = await asyncio.gather(*coros)
        assert rets == [200, 300, 300, 300]
&gt;       assert 0.3 &lt;= time.time() - t0 &lt; 0.5  # make sure they run in parallel
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       assert (1772544635.559645 - 1772544634.977466) &lt; 0.5
E        +  where 1772544635.559645 = &lt;built-in function time&gt;()
E        +    where &lt;built-in function time&gt; = time.time

test/callback_test.py:23: AssertionError
=========================== short test summary info ============================
FAILED test/callback_test.py::test_blocking - assert (1772544635.559645 - 1772544634.977466) &lt; 0.5
============= 1 failed, 165 passed, 3 skipped in 99.63s (0:01:39) ==============</pre>

EDIT: For some unknown reasons I wasn't able to build it on aarch64-darwin.
