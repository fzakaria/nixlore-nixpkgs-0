From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.warp-lang: 1.9.1 -> 1.10.0
Date: Mon, 01 Dec 2025 16:43:31 +0000
Message-ID: <462195.c3597630639@nixpkgs.nixlore.dev>
In-Reply-To: <462195@nixpkgs.nixlore.dev>
References: <462195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462195#issuecomment-3597630639
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the tests ran -- I'm still seeing a single failure, but that's not new. I think we discovered this the last time I ran tests for this package.

```console
======================================================================
test_tile_cholesky_cholesky_multiple_rhs_cpu (warp.tests.tile.test_tile_cholesky.TestTileCholesky.test_tile_cholesky_cholesky_multiple_rhs_cpu)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/p0xrh1pq8kimzgvzkf4pnhlpv8bawfaw-python3.13-warp-lang-1.10.0/lib/python3.13/site-packages/warp/tests/unittest_utils.py", line 258, in test_func
    func(self, device, **kwargs)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p0xrh1pq8kimzgvzkf4pnhlpv8bawfaw-python3.13-warp-lang-1.10.0/lib/python3.13/site-packages/warp/tests/tile/test_tile_cholesky.py", line 147, in test_tile_cholesky_cholesky_multiple_rhs
    np.testing.assert_allclose(Z_wp.numpy(), Z_np)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/75nj1zhm8aj4v3mypnsshccp5mx6ifif-python3-3.13.9-env/lib/python3.13/site-packages/numpy/testing/_private/utils.py", line 1718, in assert_allclose
    assert_array_compare(compare, actual, desired, err_msg=str(err_msg),
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                         verbose=verbose, header=header, equal_nan=equal_nan,
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                         strict=strict)
                         ^^^^^^^^^^^^^^
  File "/nix/store/75nj1zhm8aj4v3mypnsshccp5mx6ifif-python3-3.13.9-env/lib/python3.13/site-packages/numpy/testing/_private/utils.py", line 818, in assert_array_compare
    flagged = func_assert_same_pos(x, y, func=isnan, hasval='nan')
  File "/nix/store/75nj1zhm8aj4v3mypnsshccp5mx6ifif-python3-3.13.9-env/lib/python3.13/site-packages/numpy/testing/_private/utils.py", line 787, in func_assert_same_pos
    raise AssertionError(msg)
AssertionError: 
Not equal to tolerance rtol=1e-07, atol=0

nan location mismatch:
 ACTUAL: array([[ 5.304688, 11.429687, 17.554688, 23.679688, 29.804688, 35.929688,
        42.054687, 48.179688],
       [ 5.523437, 12.148437, 18.773438, 25.398437, 32.023438, 38.648438,...
 DESIRED: array([[ 5.304688, 11.429688, 17.554688, 23.679688, 29.804688, 35.929688,
        42.054688, 48.179688],
       [ 5.523438, 12.148438, 18.773438, 25.398438, 32.023438, 38.648437,...

----------------------------------------------------------------------
Ran 6012 tests in 361.522s

FAILED (failures=1, skipped=31)
ERROR: source: warp-lang-unit-tests-cpu-cuda-libmathdx failed
```
