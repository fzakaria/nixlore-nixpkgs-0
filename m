From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt-store: 0.1.3b1 -> 0.1.3
Date: Sat, 13 Dec 2025 17:33:25 +0000
Message-ID: <470332.c3649649436@nixpkgs.nixlore.dev>
In-Reply-To: <470332@nixpkgs.nixlore.dev>
References: <470332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470332#issuecomment-3649649436
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470332`
Commit: `810c3ff42167173629f7528ac55984a46a191cec`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

  :white_check_mark: 8 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-store
- python312Packages.pycrdt-store.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist

---

Error logs: `aarch64-darwin`

python313Packages.pycrdt-store
<pre>
        assert ydoc_checkpointed.array.to_py() == [float(i) for i in range(number_of_updates)]
        assert ydoc_checkpointed.array.to_py() == ydoc_manual.array.to_py()
        checkpointed_read_faster_times = read_time / read_time_checkpointed
        checkpointed_write_faster_times = write_time / write_time_checkpointed
        assert round(checkpointed_read_faster_times) &gt;= test_case[&quot;read_speedup&quot;]
&gt;       assert round(checkpointed_write_faster_times) &gt;= test_case[&quot;write_speedup&quot;]
E       assert 0 &gt;= 1
E        +  where 0 = round(0.3821593040089305)

tests/test_store.py:391: AssertionError
=============================== warnings summary ===============================
tests/test_store.py:330
  /nix/var/nix/builds/nix-build-python3.13-pycrdt-store-0.1.3.drv-0/b/source/tests/test_store.py:330: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=2)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_store.py::test_sqlite_ystore_checkpoint_loading[trio-ystore_start_stop-non-inferiority-for-small-sizes] - assert 0 &gt;= 1
============== 1 failed, 51 passed, 1 warning in 60.00s (0:01:00) ==============</pre>
