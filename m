From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 29 Jul 2026 10:50:09 +0000
Message-ID: <542206.c5116739566@nixpkgs.nixlore.dev>
In-Reply-To: <542206@nixpkgs.nixlore.dev>
References: <542206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542206#issuecomment-5116739566
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AND there is a failed test:

in ``python312Packages.scipy`` (but not ``python313Packages.scipy``)
```
FAILED lib/python3.12/site-packages/scipy/stats/tests/test_continuous.py::TestDistributions::test_support_moments_sample[Normal] - AssertionError:
Not equal to tolerance rtol=1e-07, atol=2e-09

Mismatched elements: 1 / 2 (50%)
Mismatch at index:
 [1]: 0.0 (ACTUAL), 2.0102755453969153e-09 (DESIRED)
Max absolute difference among violations: 2.01027555e-09
Max relative difference among violations: 1.
 ACTUAL: array([0., 0.])
 DESIRED: array([0.000000e+00, 2.010276e-09])
Falsifying example: test_support_moments_sample(
    self=<scipy.stats.tests.test_continuous.TestDistributions object at 0x7fffb7a30800>,
    family=scipy.stats._new_distributions.Normal,
    data=data(...),
    seed=271582488,
)
Draw 1: 0
Draw 2: BroadcastableShapes(input_shapes=((2,), ()), result_shape=(2,))
Draw 3: ()
Draw 4: ()
Draw 5: ()
Explanation:
    These lines were always and only run by failing examples:
        /nix/store/k4mnva74d3kq0c56dwc8yi3m65ws9phq-python3.12-numpy-2.5.1/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1021
        /nix/store/k4mnva74d3kq0c56dwc8yi3m65ws9phq-python3.12-numpy-2.5.1/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1022
        /nix/store/k4mnva74d3kq0c56dwc8yi3m65ws9phq-python3.12-numpy-2.5.1/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1027
        /nix/store/k4mnva74d3kq0c56dwc8yi3m65ws9phq-python3.12-numpy-2.5.1/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1028
        /nix/store/k4mnva74d3kq0c56dwc8yi3m65ws9phq-python3.12-numpy-2.5.1/lib/python3.12/site-packages/numpy/_core/arrayprint.py:1033
        (and 12 more with settings.verbosity >= verbose)

You can reproduce this example by temporarily adding @reproduce_failure('6.156.1', b'AXiccxEwYJVwZHBkcmRkdGRgALIYEIgBADT4Au8=') as a decorator on your test case
```
Given the name of the tested function, looks like a potentially flaky test to. Re-running the test, it does seems to be deterministic.
