From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-scipy-1.16.0
Date: Wed, 16 Jul 2025 20:12:45 +0000
Message-ID: <425732.c3080247171@nixpkgs.nixlore.dev>
In-Reply-To: <425732@nixpkgs.nixlore.dev>
References: <425732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425732#issuecomment-3080247171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening the issue. This log is a bit more relevant IMO:
```
=================================== FAILURES ===================================
_____________ TestDistributions.test_funcs[cdf-methods11-x-Normal] _____________
[gw20] linux -- Python 3.11.13 /nix/store/blmbwskhrdv9y3vibxbwhw7602aikfww-python3-3.11.13/bin/python3.11

self = <scipy.stats.tests.test_continuous.TestDistributions object at 0x7fff70ba2250>
family = <class 'scipy.stats._new_distributions.Normal'>, func = 'cdf'
methods = {'complement', 'log/exp', 'quadrature'}, arg = 'x'

    @pytest.mark.fail_slow(10)
>   @pytest.mark.parametrize('family', families)

lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py:227: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py:275: in test_funcs
    check_cdf2(dist, False, x, y, xy_result_shape, methods)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

dist = Normal(mu=np.float64(-0.9187317964644268), sigma=np.float64(0.7176673362763597))
log = False, x = array([-0.49592179, -0.1536084 ])
y = array([-0.88491264,         inf]), result_shape = (2,)
methods = {'log/exp', 'quadrature', 'subtraction'}

    def check_cdf2(dist, log, x, y, result_shape, methods):
        # Specialized test for 2-arg cdf since the interface is a bit different
        # from the other methods. Here, we'll use 1-arg cdf as a reference, and
        # since we have already checked 1-arg cdf in `check_nans_and_edges`, this
        # checks the equivalent of both `check_dist_func` and
        # `check_nans_and_edges`.
        methods = methods.copy()
    
        if log:
            if dist._overrides('_logcdf2_formula'):
                methods.add('formula')
            if dist._overrides('_logcdf_formula') or dist._overrides('_logccdf_formula'):
                methods.add('subtraction')
            if (dist._overrides('_cdf_formula')
                    or dist._overrides('_ccdf_formula')):
                methods.add('log/exp')
        else:
            if dist._overrides('_cdf2_formula'):
                methods.add('formula')
            if dist._overrides('_cdf_formula') or dist._overrides('_ccdf_formula'):
                methods.add('subtraction')
            if (dist._overrides('_logcdf_formula')
                    or dist._overrides('_logccdf_formula')):
                methods.add('log/exp')
    
        ref = dist.cdf(y) - dist.cdf(x)
        np.testing.assert_equal(ref.shape, result_shape)
    
        if result_shape == tuple():
            assert np.isscalar(ref)
    
        for method in methods:
            if isinstance(dist, DiscreteDistribution):
                message = ("Two argument cdf functions are currently only supported for "
                           "continuous distributions.")
                with pytest.raises(NotImplementedError, match=message):
                    res = (np.exp(dist.logcdf(x, y, method=method)) if log
                           else dist.cdf(x, y, method=method))
                continue
            res = (np.exp(dist.logcdf(x, y, method=method)) if log
                   else dist.cdf(x, y, method=method))
>           np.testing.assert_allclose(res, ref, atol=1e-14)
E           AssertionError: 
E           Not equal to tolerance rtol=1e-07, atol=1e-14
E           
E           Mismatched elements: 1 / 2 (50%)
E           Max absolute difference among violations: 3.42244257e-06
E           Max relative difference among violations: 2.3902497e-05
E            ACTUAL: array([-0.203325,  0.143187])
E            DESIRED: array([-0.203325,  0.143183])
E           Falsifying example: test_funcs(
E               self=<scipy.stats.tests.test_continuous.TestDistributions object at 0x7fff70ba2250>,
E               family=scipy.stats._new_distributions.Normal,
E               func='cdf',
E               methods={'complement', 'log/exp', 'quadrature'},
E               arg='x',
E               data=data(...),
E               seed=11720,
E           )
E           Draw 1: 0
E           Draw 2: BroadcastableShapes(input_shapes=((), ()), result_shape=())
E           Draw 3: (2,)
E           Draw 4: (2,)
E           Explanation:
E               These lines were always and only run by failing examples:
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1009
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1010
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1015
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1016
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1021
E                   (and 11 more with settings.verbosity >= verbose)
E           
E           You can reproduce this example by temporarily adding @reproduce_failure('6.131.17', b'AXicc9I94cgAgmDE5MjICOFAaQBQRAQJ') as a decorator on your test case

lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py:536: AssertionError
```
It is a regression due to my commit:

cc642ccc8b70

I just didn't check whether that failure is observed with Python 3.11. I readded it with a conditional here:

- https://github.com/NixOS/nixpkgs/pull/425900

For reference, we are talking about the upstream issue:

- https://github.com/scipy/scipy/issues/22789

You should be able to create an overlay that fix the build failure for you, and not cause too many rebuilds - since we are talking about Python 3.11, which is 'recursed into` nowadays. Otherwise this failure would have been observed before it reached the unstable channel.
