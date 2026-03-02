From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: fix gfx906 only failure
Date: Mon, 02 Mar 2026 07:43:18 +0000
Message-ID: <495648.c3982678325@nixpkgs.nixlore.dev>
In-Reply-To: <495648@nixpkgs.nixlore.dev>
References: <495648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495648#issuecomment-3982678325
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a failure later in the build after cherry-picking these commits onto [this branch](https://github.com/Wulfsta/nixpkgs/tree/vllm-gfx906). I can try without cherry-picking if you think that will help, but here is the error:

Error
```
python3.13-torch> Executing pythonRemoveTestsDir
python3.13-torch> Finished executing pythonRemoveTestsDir
python3.13-torch> fixupPhase completed in 34 seconds
python3.13-torch> Running phase: pythonCatchConflictsPhase
python3.13-torch> Running phase: pythonRemoveBinBytecodePhase
python3.13-torch> Running phase: pythonImportsCheckPhase
python3.13-torch> Executing pythonImportsCheckPhase
python3.13-torch> Check whether the following modules can be imported: torch
python3.13-torch> Traceback (most recent call last):
python3.13-torch>   File "<string>", line 1, in <module>
python3.13-torch>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
python3.13-torch>                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-torch>   File "<string>", line 1, in <lambda>
python3.13-torch>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
python3.13-torch>                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
python3.13-torch>   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
python3.13-torch>     return _bootstrap._gcd_import(name[level:], package, level)
python3.13-torch>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-torch>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
python3.13-torch>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
python3.13-torch>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
python3.13-torch>   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
python3.13-torch>   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
python3.13-torch>   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
python3.13-torch>   File "/nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/__init__.py", line 427, in <module>
python3.13-torch>     from torch._C import *  # noqa: F403
python3.13-torch>     ^^^^^^^^^^^^^^^^^^^^^^
python3.13-torch> ImportError: /nix/store/3b9nx8qh3k1zcc8a8kc2nv7cbd6fgcgg-miopen-7.1.1/lib/libMIOpen.so.1: undefined symbol: _ZN2ck16tensor_operation6device8instance59add_device_conv2d_bwd_data_xdl_nhwc_kyxc_nhwk_f16_instancesERSt6vectorISt10unique_ptrINS1_17DeviceConvBwdDataILi2ENS_13tensor_layout11convolution4NHWCENS7_4KYXCENS7_4NHWKEDF16_DF16_DF16_NS0_12element_wise11PassThroughESC_SC_EESt14default_deleteISD_EESaISG_EE
error: Cannot build '/nix/store/04nnk4xxfixnwi72yihmaws0129lzany-python3.13-torch-2.9.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3qffk87jk96mry6q6fi1kagk738na7iz-python3.13-torch-2.9.1-dist
         /nix/store/acsszx758qbn4cdpdk91d2miwh7scpar-python3.13-torch-2.9.1-dev
         /nix/store/c7hbdzd7pawcj7fiif5l7qrbapk8nkc4-python3.13-torch-2.9.1-cxxdev
         /nix/store/f0lz612mpspwd8177s67jrbwlfvxgq38-python3.13-torch-2.9.1-lib
         /nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1
       Last 25 log lines:
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: torch
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/__init__.py", line 427, in <module>
       >     from torch._C import *  # noqa: F403
       >     ^^^^^^^^^^^^^^^^^^^^^^
       > ImportError: /nix/store/3b9nx8qh3k1zcc8a8kc2nv7cbd6fgcgg-miopen-7.1.1/lib/libMIOpen.so.1: undefined symbol: _ZN2ck16tensor_operation6device8instance59add_device_conv2d_bwd_data_xdl_nhwc_kyxc_nhwk_f16_instancesERSt6vectorISt10unique_ptrINS1_17DeviceConvBwdDataILi2ENS_13tensor_layout11convolution4NHWCENS7_4KYXCENS7_4NHWKEDF16_DF16_DF16_NS0_12element_wise11PassThroughESC_SC_EESt14default_deleteISD_EESaISG_EE
       For full logs, run:
         nix log /nix/store/04nnk4xxfixnwi72yihmaws0129lzany-python3.13-torch-2.9.1.drv
error: Cannot build '/nix/store/04nnk4xxfixnwi72yihmaws0129lzany-python3.13-torch-2.9.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3qffk87jk96mry6q6fi1kagk738na7iz-python3.13-torch-2.9.1-dist
         /nix/store/acsszx758qbn4cdpdk91d2miwh7scpar-python3.13-torch-2.9.1-dev
         /nix/store/c7hbdzd7pawcj7fiif5l7qrbapk8nkc4-python3.13-torch-2.9.1-cxxdev
         /nix/store/f0lz612mpspwd8177s67jrbwlfvxgq38-python3.13-torch-2.9.1-lib
         /nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1
       Last 25 log lines:
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: torch
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/__init__.py", line 427, in <module>
       >     from torch._C import *  # noqa: F403
       >     ^^^^^^^^^^^^^^^^^^^^^^
       > ImportError: /nix/store/3b9nx8qh3k1zcc8a8kc2nv7cbd6fgcgg-miopen-7.1.1/lib/libMIOpen.so.1: undefined symbol: _ZN2ck16tensor_operation6device8instance59add_device_conv2d_bwd_data_xdl_nhwc_kyxc_nhwk_f16_instancesERSt6vectorISt10unique_ptrINS1_17DeviceConvBwdDataILi2ENS_13tensor_layout11convolution4NHWCENS7_4KYXCENS7_4NHWKEDF16_DF16_DF16_NS0_12element_wise11PassThroughESC_SC_EESt14default_deleteISD_EESaISG_EE
       For full logs, run:
         nix log /nix/store/04nnk4xxfixnwi72yihmaws0129lzany-python3.13-torch-2.9.1.drv
error: Cannot build '/nix/store/04nnk4xxfixnwi72yihmaws0129lzany-python3.13-torch-2.9.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3qffk87jk96mry6q6fi1kagk738na7iz-python3.13-torch-2.9.1-dist
         /nix/store/acsszx758qbn4cdpdk91d2miwh7scpar-python3.13-torch-2.9.1-dev
         /nix/store/c7hbdzd7pawcj7fiif5l7qrbapk8nkc4-python3.13-torch-2.9.1-cxxdev
         /nix/store/f0lz612mpspwd8177s67jrbwlfvxgq38-python3.13-torch-2.9.1-lib
         /nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1
       Last 25 log lines:
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: torch
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/i09vzrdcjzprxh1bwq07i1m35rvhgh5n-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/__init__.py", line 427, in <module>
       >     from torch._C import *  # noqa: F403
       >     ^^^^^^^^^^^^^^^^^^^^^^
       > ImportError: /nix/store/3b9nx8qh3k1zcc8a8kc2nv7cbd6fgcgg-miopen-7.1.1/lib/libMIOpen.so.1: undefined symbol: _ZN2ck16tensor_operation6device8instance59add_device_conv2d_bwd_data_xdl_nhwc_kyxc_nhwk_f16_instancesERSt6vectorISt10unique_ptrINS1_17DeviceConvBwdDataILi2ENS_13tensor_layout11convolution4NHWCENS7_4KYXCENS7_4NHWKEDF16_DF16_DF16_NS0_12element_wise11PassThroughESC_SC_EESt14default_deleteISD_EESaISG_EE
       For full logs, run:
         nix log /nix/store/04nnk4xxfixnwi72yihmaws0129lzany-python3.13-torch-2.9.1.drv
error: Cannot build '/nix/store/gm4w63g0acipwsdx3x0c6k6pxjgb6ysn-python3-3.13.11-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l3ryy7i23a22a5vb8h2irrqcgn09xjlv-python3-3.13.11-env
error: Cannot build '/nix/store/hgwdh02jn3yywn7vhssvcagma7a4wz5h-nix-shell-env.drv'.
       Reason: 1 dependency failed.
```
