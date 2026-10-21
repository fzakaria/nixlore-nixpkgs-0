From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.filelock: 3.32.4 -> 4.1.2
Date: Wed, 21 Oct 2026 12:48:38 +0000
Message-ID: <574125.c6316358072@nixpkgs.nixlore.dev>
In-Reply-To: <574125@nixpkgs.nixlore.dev>
References: <574125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574125#issuecomment-6316358072
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda does not build on aarch64-linux

```
error: Cannot build '/nix/store/khm21ia25367zx4hfkmx5cvi9z6hs1xz-python3.14-filelock-4.1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/04l2b4k4a8w1p6jpfjwnfr7bclhczvgx-python3.14-filelock-4.1.2-dist
         /nix/store/njdkg9ryavvcd6pb590zghsgi6qkwg4x-python3.14-filelock-4.1.2
       Last 25 log lines:
       >     
       >         # Linking the symlink back would follow it and publish the victim file's inode at the lock path.
       > >       assert ([path.is_symlink() for path in stale_lock.parent.glob("test.lock.break.*")], stale_lock.exists()) == (
       >             [True],
       >             False,
       >         )
       > E       assert ([], False) == ([True], False)
       > E         
       > E         At index 0 diff: [] != [True]
       > E         
       > E         Full diff:
       > E           (
       > E         -     [
       > E         -         True,
       > E         -     ],
       > E         +     [],
       > E         ?     +
       > E               False,
       > E           )
       >
       > tests/test_util.py:144: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_soft_stale.py::test_stale_break_racing_a_successor_admits_no_third_holder - Failed: DID NOT RAISE TimeoutError
       > FAILED tests/test_util.py::test_break_lock_file_leaves_a_swapped_in_symlink_aside - assert ([], False) == ([True], False)
       > ============ 2 failed, 1944 passed, 31 skipped in 157.36s (0:02:37) ============
       For full logs, run:
         nix log /nix/store/khm21ia25367zx4hfkmx5cvi9z6hs1xz-python3.14-filelock-4.1.2.drv
```
