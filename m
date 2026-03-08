From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: link transformers into test code on Darwin
Date: Sun, 08 Mar 2026 20:20:06 +0000
Message-ID: <496019.c4019922349@nixpkgs.nixlore.dev>
In-Reply-To: <496019@nixpkgs.nixlore.dev>
References: <496019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496019#issuecomment-4019922349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496019 --package python314Packages.accelerate --package python3Packages.accelerate`
Commit: `8a47eb6951478895d6a461b669d060506cffb622`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python314Packages.accelerate
- python314Packages.accelerate.dist (python314Packages.accelerate.dist.dist)
- python3Packages.accelerate
- python3Packages.accelerate.dist (python3Packages.accelerate.dist.dist)

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python314Packages.accelerate
- python314Packages.accelerate.dist (python314Packages.accelerate.dist.dist)
- python3Packages.accelerate
- python3Packages.accelerate.dist (python3Packages.accelerate.dist.dist)

---

Error logs: `x86_64-darwin`

python314Packages.accelerate
<pre>E       ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/1m6pn15d8ix790vvfzsc0bqgrgajkgkj-python3.14-transformers-5.3.0/lib/python3.14/site-packages/transformers/modeling_utils.py)

tests/test_accelerator.py:806: ImportError
=============================== warnings summary ===============================
../../../../../store/hd8b96xjxwkbz14a6fjcch8ggs1asfpi-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/test_utils/testing.py:613
  /nix/store/hd8b96xjxwkbz14a6fjcch8ggs1asfpi-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/test_utils/testing.py:613: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    return pytest.mark.order(1)(test_case)

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/hd8b96xjxwkbz14a6fjcch8ggs1asfpi-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/utils/operations.py:127: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/c6gq8kbkif696vypy8kgg5q5dxp504yr-python3.14-torch-2.10.0/lib/python3.14/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /nix/var/nix/builds/nix-64508-1194044308/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_accelerator.py::AcceleratorTester::test_nested_hook - ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/1m6pn15d8ix790vvfzsc0bqgrgajkgkj-python3.14-transformers-5.3.0/lib/python3.14/site-packages/transformers/modeling_utils.py)
=== 1 failed, 219 passed, 169 skipped, 113 deselected, 3 warnings in 30.16s ====</pre>

python3Packages.accelerate
<pre>E       ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/fh4gwrly7bsk2gm7cj7yas9gkjamw3cq-python3.13-transformers-5.3.0/lib/python3.13/site-packages/transformers/modeling_utils.py)

tests/test_accelerator.py:806: ImportError
=============================== warnings summary ===============================
../../../../../store/3q4dlxgjqdg23z8qy4k9vf39hqyijbav-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:613
  /nix/store/3q4dlxgjqdg23z8qy4k9vf39hqyijbav-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:613: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    return pytest.mark.order(1)(test_case)

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/3q4dlxgjqdg23z8qy4k9vf39hqyijbav-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/utils/operations.py:127: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/0pblmar174i6scs7k25g2mdzqh0ny4xy-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /nix/var/nix/builds/nix-33136-2776271268/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_accelerator.py::AcceleratorTester::test_nested_hook - ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/fh4gwrly7bsk2gm7cj7yas9gkjamw3cq-python3.13-transformers-5.3.0/lib/python3.13/site-packages/transformers/modeling_utils.py)
=== 1 failed, 219 passed, 169 skipped, 113 deselected, 3 warnings in 25.71s ====</pre>

---

Error logs: `aarch64-darwin`

python314Packages.accelerate
<pre>E       ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/bwg4s9ylh5wh5fsqjpf5d48370q70fdb-python3.14-transformers-5.3.0/lib/python3.14/site-packages/transformers/modeling_utils.py)

tests/test_accelerator.py:806: ImportError
=============================== warnings summary ===============================
../../../../../store/qwj3ik90b3xp2gn94863r4awip5bp8jn-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/test_utils/testing.py:613
  /nix/store/qwj3ik90b3xp2gn94863r4awip5bp8jn-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/test_utils/testing.py:613: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    return pytest.mark.order(1)(test_case)

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/qwj3ik90b3xp2gn94863r4awip5bp8jn-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/utils/operations.py:127: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/qcaqam2hlirqs9rpvi0cjf7gwhy1dmw2-python3.14-torch-2.10.0/lib/python3.14/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /nix/var/nix/builds/nix-37376-1032295494/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_accelerator.py::AcceleratorTester::test_nested_hook - ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/bwg4s9ylh5wh5fsqjpf5d48370q70fdb-python3.14-transformers-5.3.0/lib/python3.14/site-packages/transformers/modeling_utils.py)
=== 1 failed, 219 passed, 169 skipped, 113 deselected, 3 warnings in 29.83s ====</pre>

python3Packages.accelerate
<pre>E       ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/ha5a4jimpq5fm3ncas6ib5vd2szcm4m3-python3.13-transformers-5.3.0/lib/python3.13/site-packages/transformers/modeling_utils.py)

tests/test_accelerator.py:806: ImportError
=============================== warnings summary ===============================
../../../../../store/rnllh94j4087mr5yvi9d3xqb4a6w9wvb-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:613
  /nix/store/rnllh94j4087mr5yvi9d3xqb4a6w9wvb-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:613: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    return pytest.mark.order(1)(test_case)

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/rnllh94j4087mr5yvi9d3xqb4a6w9wvb-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/utils/operations.py:127: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/haazy8fb2a2jw99qjrjkcr1sd5c97hkk-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /nix/var/nix/builds/nix-46506-1800424071/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_accelerator.py::AcceleratorTester::test_nested_hook - ImportError: cannot import name &#x27;PretrainedConfig&#x27; from &#x27;transformers.modeling_utils&#x27; (/nix/store/ha5a4jimpq5fm3ncas6ib5vd2szcm4m3-python3.13-transformers-5.3.0/lib/python3.13/site-packages/transformers/modeling_utils.py)
=== 1 failed, 219 passed, 169 skipped, 113 deselected, 3 warnings in 27.09s ====</pre>
