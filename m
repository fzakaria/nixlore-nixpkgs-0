From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 15:46:48 +0000
Message-ID: <569264.c5955988691@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5955988691
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Python-patches-picking path, next failure is this Django test in `/nix/store/qlngm36sag7apapr2z9smjz6bhij27nz-python3.12-django-5.2.17.drv`:

```
======================================================================
ERROR: test_dimensions (model_fields.test_imagefield.TwoImageFieldTests.test_dimensions)
Dimensions are updated correctly in various situations.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/unittest/case.py", line 58, in testPartExecutor
    yield
  File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/unittest/case.py", line 671, in doCleanups
    self._callCleanup(function, *args, **kwargs)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/unittest/case.py", line 597, in _callCleanup
    function(*args, **kwargs)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/shutil.py", line 759, in rmtree
    _rmtree_safe_fd(stack, onexc)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/shutil.py", line 703, in _rmtree_safe_fd
    onexc(func, path, err)
    ^^^^^^^^^^^^^^^^^
  File "/nix/store/v7wvwm1bpm6kzlqgw33m98arm7sw40ln-python3-3.12.15/lib/python3.12/shutil.py", line 662, in _rmtree_safe_fd
    os.rmdir(name, dir_fd=dirfd)
    ^^^^^^^^^^^^^^^^^
OSError: [Errno 39] Directory not empty: '/build/django_5t78v2bm/tmpwgnmchkm'

----------------------------------------------------------------------
Ran 18166 tests in 88.571s

FAILED (errors=1, skipped=1439, expected failures=5)
```

Might be racy cleanup -> flaky

Edit: Yup, flaky, rebuliding made it disappear.
