From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq: 2.0.1 -> 2.1.0
Date: Mon, 25 May 2026 14:29:50 +0000
Message-ID: <524033.c4535024227@nixpkgs.nixlore.dev>
In-Reply-To: <524033@nixpkgs.nixlore.dev>
References: <524033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524033#issuecomment-4535024227
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524033`
Commit: `242c98b4f59f6c7489ef8839210f878c3a2d1ee0`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

  :white_check_mark: 6 packages built:

- python313Packages.dramatiq
- python313Packages.dramatiq-eager-broker
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-eager-broker
- python314Packages.periodiq

---

python313Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/zck3xkh1lf4lc260b2pr3pmdypwsc1ix-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/zck3xkh1lf4lc260b2pr3pmdypwsc1ix-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/builds/nix-65171-2824997655/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;ba016a05-96d2-4b28-a151-7d9c41504e51&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-25 14:26:15,198] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-25 14:26:15,433] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
=================== 1 failed, 23 passed, 11 skipped in 9.95s ===================</pre>

python314Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/g2z9jakwdfy91fha384kiqwzs1vrj1xr-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/g2z9jakwdfy91fha384kiqwzs1vrj1xr-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/builds/nix-65171-2824997659/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;49633956-61ff-4282-8d1c-a253ddd45666&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-25 14:29:44,842] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-25 14:29:45,149] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
================== 1 failed, 23 passed, 11 skipped in 10.07s ===================</pre>
