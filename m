From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scalene: 2.2.1 -> 2.4.0
Date: Fri, 13 Nov 2026 14:43:33 +0000
Message-ID: <587318.c6856239201@nixpkgs.nixlore.dev>
In-Reply-To: <587318@nixpkgs.nixlore.dev>
References: <587318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587318#issuecomment-6856239201
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587318`
Commit: `fab5b45605724e1de592ca77359e9528256064d2`

---
### `x86_64-linux`

  ✅ 3 packages built:

- python314Packages.scalene
- scalene
- python313Packages.scalene

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- python313Packages.scalene
- scalene
- python314Packages.scalene

---

Error logs: `aarch64-darwin`

python313Packages.scalene
<pre>=============================== warnings summary ===============================
tests/test_async_profiling.py::TestScaleneAsyncState::test_get_suspended_snapshot_empty
  /nix/store/xh8nqrzyh7zc6y18qdxgj37qyf3sjr1i-python3.13-scalene-2.4.0/lib/python3.13/site-packages/scalene/scalene_async.py:152: DeprecationWarning: There is no current event loop
    loop = asyncio.get_event_loop()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_issue1032_core_utilization_clamp.py::test_core_utilization_within_bounds_under_blas_load - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;scalene&#x27;, &#x27;run&#x27;, &#x27;--cpu-only&#x27;, &#x27;-o&#x27;, &#x27;/nix/var/nix/builds/nix-39890-1634904214/scalene_1032_2z0ecjsa/profile.json&#x27;, &#x27;/nix/var/nix/builds/nix-39890-1634904214/scalene_1032_2z0ecjsa/mwe.py&#x27;]&#x27; timed out after 300 seconds
FAILED tests/test_native_stacks.py::test_unwind_native_stack_returns_caller_frames - AssertionError: expected at least one frame
assert 0 &gt;= 1
 +  where 0 = len(())
FAILED tests/test_native_stacks.py::test_resolve_ip_recovers_cpython_symbols - AssertionError: expected CPython-eval symbols among resolved IPs, got []
assert False
 +  where False = any(&lt;generator object test_resolve_ip_recovers_cpython_symbols.&lt;locals&gt;.&lt;genexpr&gt; at 0x106bfc380&gt;)
FAILED tests/test_native_stacks.py::test_signal_handler_captures_interrupted_stack - assert False is True
FAILED tests/test_native_stacks.py::test_scalene_subprocess_with_stacks_smoke - AssertionError: expected at least one native frame across combined_stacks when --stacks is set and Scalene successfully sampled the workload
assert False
FAILED tests/test_perthread_stack_stitching.py::test_perthread_native_stack_stitching - AssertionError: No native frames found in combined_stacks
assert False
= 6 failed, 501 passed, 17 skipped, 7 deselected, 1 warning in 720.31s (0:12:00) =</pre>

scalene
<pre>
&gt;           assert has_native_frames, &quot;No native frames found in combined_stacks&quot;
E           AssertionError: No native frames found in combined_stacks
E           assert False

tests/test_perthread_stack_stitching.py:498: AssertionError
=========================== short test summary info ============================
FAILED tests/test_issue1032_core_utilization_clamp.py::test_core_utilization_within_bounds_under_blas_load - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;scalene&#x27;, &#x27;run&#x27;, &#x27;--cpu-only&#x27;, &#x27;-o&#x27;, &#x27;/nix/var/nix/builds/nix-39898-1740926296/scalene_1032_gft43xmz/profile.json&#x27;, &#x27;/nix/var/nix/builds/nix-39898-1740926296/scalene_1032_gft43xmz/mwe.py&#x27;]&#x27; timed out after 300 seconds
FAILED tests/test_native_stacks.py::test_unwind_native_stack_returns_caller_frames - AssertionError: expected at least one frame
assert 0 &gt;= 1
 +  where 0 = len(())
FAILED tests/test_native_stacks.py::test_resolve_ip_recovers_cpython_symbols - AssertionError: expected CPython-eval symbols among resolved IPs, got []
assert False
 +  where False = any(&lt;generator object test_resolve_ip_recovers_cpython_symbols.&lt;locals&gt;.&lt;genexpr&gt; at 0x1059282b0&gt;)
FAILED tests/test_native_stacks.py::test_signal_handler_captures_interrupted_stack - assert False is True
FAILED tests/test_native_stacks.py::test_scalene_subprocess_with_stacks_smoke - AssertionError: expected at least one native frame across combined_stacks when --stacks is set and Scalene successfully sampled the workload
assert False
FAILED tests/test_perthread_stack_stitching.py::test_perthread_native_stack_stitching - AssertionError: No native frames found in combined_stacks
assert False
===== 6 failed, 501 passed, 17 skipped, 7 deselected in 523.38s (0:08:43) ======</pre>

python314Packages.scalene
<pre>
&gt;           assert has_native_frames, &quot;No native frames found in combined_stacks&quot;
E           AssertionError: No native frames found in combined_stacks
E           assert False

tests/test_perthread_stack_stitching.py:498: AssertionError
=========================== short test summary info ============================
FAILED tests/test_issue1032_core_utilization_clamp.py::test_core_utilization_within_bounds_under_blas_load - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;scalene&#x27;, &#x27;run&#x27;, &#x27;--cpu-only&#x27;, &#x27;-o&#x27;, &#x27;/nix/var/nix/builds/nix-42038-2933863011/scalene_1032_j9v03kry/profile.json&#x27;, &#x27;/nix/var/nix/builds/nix-42038-2933863011/scalene_1032_j9v03kry/mwe.py&#x27;]&#x27; timed out after 300 seconds
FAILED tests/test_native_stacks.py::test_unwind_native_stack_returns_caller_frames - AssertionError: expected at least one frame
assert 0 &gt;= 1
 +  where 0 = len(())
FAILED tests/test_native_stacks.py::test_resolve_ip_recovers_cpython_symbols - AssertionError: expected CPython-eval symbols among resolved IPs, got []
assert False
 +  where False = any(&lt;generator object test_resolve_ip_recovers_cpython_symbols.&lt;locals&gt;.&lt;genexpr&gt; at 0x1190f98a0&gt;)
FAILED tests/test_native_stacks.py::test_signal_handler_captures_interrupted_stack - assert False is True
FAILED tests/test_native_stacks.py::test_scalene_subprocess_with_stacks_smoke - AssertionError: expected at least one native frame across combined_stacks when --stacks is set and Scalene successfully sampled the workload
assert False
FAILED tests/test_perthread_stack_stitching.py::test_perthread_native_stack_stitching - AssertionError: No native frames found in combined_stacks
assert False
===== 6 failed, 500 passed, 18 skipped, 7 deselected in 629.47s (0:10:29) ======</pre>
