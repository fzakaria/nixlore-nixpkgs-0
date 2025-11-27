From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: disable pythonImportsCheck when cudaSupport is enabled
Date: Thu, 27 Nov 2025 22:44:19 +0000
Message-ID: <465751.c3587443794@nixpkgs.nixlore.dev>
In-Reply-To: <465751@nixpkgs.nixlore.dev>
References: <465751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465751#issuecomment-3587443794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465751 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `bc4e59413e03dd64cdd4193ed2ffbff6d232dd1d`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist

---

Error logs: `x86_64-linux`

python312Packages.llm-gguf
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/p1i27w3wjjhdlf8f4icgnn8fy40i6w8s-python3.12-llm-gguf-0.2/lib/python3.12/site-packages/llm_gguf.py&quot;, line 4, in &lt;module&gt;
    from llama_cpp import Llama
  File &quot;/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/__init__.py&quot;, line 1, in &lt;module&gt;
    from .llama_cpp import *
  File &quot;/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/llama_cpp.py&quot;, line 38, in &lt;module&gt;
    _lib = load_shared_library(_lib_base_name, _base_path)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/_ctypes_extensions.py&quot;, line 69, in load_shared_library
    raise RuntimeError(f&quot;Failed to load shared library &#x27;{lib_path}&#x27;: {e}&quot;)
RuntimeError: Failed to load shared library &#x27;/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory</pre>

python312Packages.outlines
<pre>/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/ctypes/__init__.py:379: in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: libcuda.so.1: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:
tests/models/test_llamacpp_type_adapter.py:4: in &lt;module&gt;
    from llama_cpp import LogitsProcessorList
/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/__init__.py:1: in &lt;module&gt;
    from .llama_cpp import *
/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/llama_cpp.py:38: in &lt;module&gt;
    _lib = load_shared_library(_lib_base_name, _base_path)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/_ctypes_extensions.py:69: in load_shared_library
    raise RuntimeError(f&quot;Failed to load shared library &#x27;{lib_path}&#x27;: {e}&quot;)
E   RuntimeError: Failed to load shared library &#x27;/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory
=========================== short test summary info ============================
ERROR tests/models/test_llamacpp_type_adapter.py - RuntimeError: Failed to load shared library &#x27;/nix/store/1kkfw0ckh4hz7hpyxfgw0jyv6ivfixm4-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 60 deselected, 1 error in 11.29s =======================</pre>

python313Packages.llm-gguf
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/3hbwnjvjg9cgk7mpbnnm2w2l6852q41p-python3.13-llm-gguf-0.2/lib/python3.13/site-packages/llm_gguf.py&quot;, line 4, in &lt;module&gt;
    from llama_cpp import Llama
  File &quot;/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/__init__.py&quot;, line 1, in &lt;module&gt;
    from .llama_cpp import *
  File &quot;/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/llama_cpp.py&quot;, line 38, in &lt;module&gt;
    _lib = load_shared_library(_lib_base_name, _base_path)
  File &quot;/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/_ctypes_extensions.py&quot;, line 69, in load_shared_library
    raise RuntimeError(f&quot;Failed to load shared library &#x27;{lib_path}&#x27;: {e}&quot;)
RuntimeError: Failed to load shared library &#x27;/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory</pre>

python313Packages.outlines
<pre>/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/ctypes/__init__.py:390: in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: libcuda.so.1: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:
tests/models/test_llamacpp_type_adapter.py:4: in &lt;module&gt;
    from llama_cpp import LogitsProcessorList
/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/__init__.py:1: in &lt;module&gt;
    from .llama_cpp import *
/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/llama_cpp.py:38: in &lt;module&gt;
    _lib = load_shared_library(_lib_base_name, _base_path)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/_ctypes_extensions.py:69: in load_shared_library
    raise RuntimeError(f&quot;Failed to load shared library &#x27;{lib_path}&#x27;: {e}&quot;)
E   RuntimeError: Failed to load shared library &#x27;/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory
=========================== short test summary info ============================
ERROR tests/models/test_llamacpp_type_adapter.py - RuntimeError: Failed to load shared library &#x27;/nix/store/ah5qqm75z32nw41zwb40n3kyfivrnm0h-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 60 deselected, 1 error in 11.66s =======================</pre>

---

Error logs: `aarch64-linux`

python312Packages.llm-gguf
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/p8k7q987w811yk9m2paqpyy4xs91wgcm-python3.12-llm-gguf-0.2/lib/python3.12/site-packages/llm_gguf.py&quot;, line 4, in &lt;module&gt;
    from llama_cpp import Llama
  File &quot;/nix/store/rwkz34fwk8qqgb1cgcyl1llcjlnkbfm1-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/__init__.py&quot;, line 1, in &lt;module&gt;
    from .llama_cpp import *
  File &quot;/nix/store/rwkz34fwk8qqgb1cgcyl1llcjlnkbfm1-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/llama_cpp.py&quot;, line 38, in &lt;module&gt;
    _lib = load_shared_library(_lib_base_name, _base_path)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rwkz34fwk8qqgb1cgcyl1llcjlnkbfm1-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/_ctypes_extensions.py&quot;, line 69, in load_shared_library
    raise RuntimeError(f&quot;Failed to load shared library &#x27;{lib_path}&#x27;: {e}&quot;)
RuntimeError: Failed to load shared library &#x27;/nix/store/rwkz34fwk8qqgb1cgcyl1llcjlnkbfm1-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory</pre>

python313Packages.llm-gguf
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/69j76mgh8qfvsxyzbwilpnpvw8xazfpq-python3.13-llm-gguf-0.2/lib/python3.13/site-packages/llm_gguf.py&quot;, line 4, in &lt;module&gt;
    from llama_cpp import Llama
  File &quot;/nix/store/p0rk7bp5pc0n30hqlx1d8qn0qkpck7s1-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/__init__.py&quot;, line 1, in &lt;module&gt;
    from .llama_cpp import *
  File &quot;/nix/store/p0rk7bp5pc0n30hqlx1d8qn0qkpck7s1-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/llama_cpp.py&quot;, line 38, in &lt;module&gt;
    _lib = load_shared_library(_lib_base_name, _base_path)
  File &quot;/nix/store/p0rk7bp5pc0n30hqlx1d8qn0qkpck7s1-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/_ctypes_extensions.py&quot;, line 69, in load_shared_library
    raise RuntimeError(f&quot;Failed to load shared library &#x27;{lib_path}&#x27;: {e}&quot;)
RuntimeError: Failed to load shared library &#x27;/nix/store/p0rk7bp5pc0n30hqlx1d8qn0qkpck7s1-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/lib/libllama.so&#x27;: libcuda.so.1: cannot open shared object file: No such file or directory</pre>
