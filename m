From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Mon, 07 Sep 2026 20:22:32 +0000
Message-ID: <550937.r5134786097@nixpkgs.nixlore.dev>
In-Reply-To: <550937@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#pullrequestreview-5134786097
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lets of failures in in `tests/compute`. also:
```
                            ~~~~~~~~~^^
  File "/nix/store/2338jwwxn30w5nj2df5k98g1zc6xy6i4-python3.14-numba-0.66.0/lib/python3.14/site-packages/numba/cuda/cudadrv/nvvm.py", line 144, in __new__
    raise NvvmSupportError(errmsg % e)
numba.cuda.cudadrv.error.NvvmSupportError: libNVVM cannot be found. Do `conda install cudatoolkit`:
libnvvm.so: cannot open shared object file: No such file or directory
________________ test_compute_examples_struct_struct_transform _________________

    def test_func():
>       assert run_example_module(mod_name, disp_name)
E       AssertionError: assert False
E        +  where False = run_example_module('compute.examples.struct.struct_transform', 'Compute - Struct - Struct Transform')

tests/test_examples.py:151: AssertionError
----------------------------- Captured stdout call -----------------------------
Testing Compute - Struct - Struct Transform...
✗ Compute - Struct - Struct Transform examples failed: libNVVM cannot be found. Do `conda install cudatoolkit`:
libnvvm.so: cannot open shared object file: No such file or directory
```
