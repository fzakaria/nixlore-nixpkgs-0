From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.md-toc: add atheris
Date: Wed, 06 May 2026 19:54:02 +0000
Message-ID: <509412.c4391549247@nixpkgs.nixlore.dev>
In-Reply-To: <509412@nixpkgs.nixlore.dev>
References: <509412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509412#issuecomment-4391549247
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#509412](https://github.com/NixOS/nixpkgs/pull/509412)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509412`
Commit: [`d383aa090ec8c0c38810d9afdb3317c78759ce4c`](https://github.com/NixOS/nixpkgs/commit/d383aa090ec8c0c38810d9afdb3317c78759ce4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d383aa090ec8c0c38810d9afdb3317c78759ce4c..pull/509412/head))
Merge: [`c9a41d9d6bb1fe13b050def9bc71ab39bfa2853d`](https://github.com/NixOS/nixpkgs/commit/c9a41d9d6bb1fe13b050def9bc71ab39bfa2853d)

Logs: https://github.com/SystematicError/nixpkgs-review-gha/actions/runs/25456991710

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.atheris
- python314Packages.atheris.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

  :white_check_mark: 4 packages built:

- python313Packages.atheris
- python313Packages.atheris.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist

---

Error logs: `x86_64-linux`

python314Packages.atheris
<pre>  File &quot;/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/hcpld76jkvn177h6kg0l9z4q104pw94m-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/__init__.py&quot;, line 23, in &lt;module&gt;
    from .import_hook import instrument_imports
  File &quot;/nix/store/hcpld76jkvn177h6kg0l9z4q104pw94m-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/import_hook.py&quot;, line 37, in &lt;module&gt;
    from .instrument_bytecode import patch_code
  File &quot;/nix/store/hcpld76jkvn177h6kg0l9z4q104pw94m-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/instrument_bytecode.py&quot;, line 28, in &lt;module&gt;
    from .version_dependent import args_terminator_after_callable
  File &quot;/nix/store/hcpld76jkvn177h6kg0l9z4q104pw94m-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/version_dependent.py&quot;, line 38, in &lt;module&gt;
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: You are fuzzing on an unsupported python version: 3.14. Only 3.6 - 3.12 are supported by atheris 2.0. Use atheris 1.0 for older python versions.</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.atheris
- python313Packages.atheris.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist
- python314Packages.atheris
- python314Packages.atheris.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

---

Error logs: `aarch64-linux`

python313Packages.atheris
<pre>    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/5jvj8wbpxbbykmri9g2hzwgnbhsyrwpl-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/5jvj8wbpxbbykmri9g2hzwgnbhsyrwpl-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 356, in build_extensions
RuntimeError: Your libFuzzer version is too old; set either $CLANG_BIN to point to a more recent Clang, or $LIBFUZZER_VERSION to point directly to a more recent libFuzzer .a file. If needed, download and build the latest version of Clang:
    git clone --depth=1 https://github.com/llvm/llvm-project.git
    cd llvm-project
    cmake -DLLVM_ENABLE_PROJECTS=&#x27;clang;compiler-rt&#x27; -G &quot;Unix Makefiles&quot; -S llvm -B build
    NPROC=$(sysctl -n hw.logicalcpu 2&gt;/dev/null || nproc)
    cmake --build build --parallel $NPROC # This step is very slow.
Then, set $CLANG_BIN=&quot;$(pwd)/bin/clang&quot; and run pip again.
You should use this same Clang for building any Python extensions you plan to fuzz.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.atheris
<pre>    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/6k4yigwl628j5rblvp5y6q6vqmkaigdk-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/6k4yigwl628j5rblvp5y6q6vqmkaigdk-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 356, in build_extensions
RuntimeError: Your libFuzzer version is too old; set either $CLANG_BIN to point to a more recent Clang, or $LIBFUZZER_VERSION to point directly to a more recent libFuzzer .a file. If needed, download and build the latest version of Clang:
    git clone --depth=1 https://github.com/llvm/llvm-project.git
    cd llvm-project
    cmake -DLLVM_ENABLE_PROJECTS=&#x27;clang;compiler-rt&#x27; -G &quot;Unix Makefiles&quot; -S llvm -B build
    NPROC=$(sysctl -n hw.logicalcpu 2&gt;/dev/null || nproc)
    cmake --build build --parallel $NPROC # This step is very slow.
Then, set $CLANG_BIN=&quot;$(pwd)/bin/clang&quot; and run pip again.
You should use this same Clang for building any Python extensions you plan to fuzz.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.atheris
- python313Packages.atheris.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist
- python314Packages.atheris
- python314Packages.atheris.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

---

Error logs: `x86_64-darwin`

python313Packages.atheris
<pre>    ~~~~~~~~~~~^^
  File &quot;/nix/store/hwk2cn74a7sfvwfrfh1fni3nmlkmscw4-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/hwk2cn74a7sfvwfrfh1fni3nmlkmscw4-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 353, in build_extensions
RuntimeError: Your libFuzzer version is too old.
Pleasedownload and build the latest version of Clang:
    git clone --depth=1 https://github.com/llvm/llvm-project.git
    cd llvm-project
    cmake -DLLVM_ENABLE_PROJECTS=&#x27;clang;compiler-rt&#x27; -G &quot;Unix Makefiles&quot; -S llvm -B build
    NPROC=$(sysctl -n hw.logicalcpu 2&gt;/dev/null || nproc)
    cmake --build build --parallel $NPROC # This step is very slow.
Then, set $CLANG_BIN=&quot;$(pwd)/bin/clang&quot; and run pip again.
You should use this same Clang for building any Python extensions you plan to fuzz.
Do not use Apple Clang; Apple Clang does not come with libFuzzer.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.atheris
<pre>    ~~~~~~~~~~~^^
  File &quot;/nix/store/6qhm8krgy4pl3asl7rhl4dn7hnwnhai6-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/6qhm8krgy4pl3asl7rhl4dn7hnwnhai6-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 353, in build_extensions
RuntimeError: Your libFuzzer version is too old.
Pleasedownload and build the latest version of Clang:
    git clone --depth=1 https://github.com/llvm/llvm-project.git
    cd llvm-project
    cmake -DLLVM_ENABLE_PROJECTS=&#x27;clang;compiler-rt&#x27; -G &quot;Unix Makefiles&quot; -S llvm -B build
    NPROC=$(sysctl -n hw.logicalcpu 2&gt;/dev/null || nproc)
    cmake --build build --parallel $NPROC # This step is very slow.
Then, set $CLANG_BIN=&quot;$(pwd)/bin/clang&quot; and run pip again.
You should use this same Clang for building any Python extensions you plan to fuzz.
Do not use Apple Clang; Apple Clang does not come with libFuzzer.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.atheris
- python313Packages.atheris.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist
- python314Packages.atheris
- python314Packages.atheris.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

---

Error logs: `aarch64-darwin`

python313Packages.atheris
<pre>    ~~~~~~~~~~~^^
  File &quot;/nix/store/aj4y89f1fdlsmsjr5cdggyc33swzzkl6-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/aj4y89f1fdlsmsjr5cdggyc33swzzkl6-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 353, in build_extensions
RuntimeError: Your libFuzzer version is too old.
Pleasedownload and build the latest version of Clang:
    git clone --depth=1 https://github.com/llvm/llvm-project.git
    cd llvm-project
    cmake -DLLVM_ENABLE_PROJECTS=&#x27;clang;compiler-rt&#x27; -G &quot;Unix Makefiles&quot; -S llvm -B build
    NPROC=$(sysctl -n hw.logicalcpu 2&gt;/dev/null || nproc)
    cmake --build build --parallel $NPROC # This step is very slow.
Then, set $CLANG_BIN=&quot;$(pwd)/bin/clang&quot; and run pip again.
You should use this same Clang for building any Python extensions you plan to fuzz.
Do not use Apple Clang; Apple Clang does not come with libFuzzer.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.atheris
<pre>    ~~~~~~~~~~~^^
  File &quot;/nix/store/p1srr9c8sm1gj578xjh0qz9z0668x36c-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/p1srr9c8sm1gj578xjh0qz9z0668x36c-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 353, in build_extensions
RuntimeError: Your libFuzzer version is too old.
Pleasedownload and build the latest version of Clang:
    git clone --depth=1 https://github.com/llvm/llvm-project.git
    cd llvm-project
    cmake -DLLVM_ENABLE_PROJECTS=&#x27;clang;compiler-rt&#x27; -G &quot;Unix Makefiles&quot; -S llvm -B build
    NPROC=$(sysctl -n hw.logicalcpu 2&gt;/dev/null || nproc)
    cmake --build build --parallel $NPROC # This step is very slow.
Then, set $CLANG_BIN=&quot;$(pwd)/bin/clang&quot; and run pip again.
You should use this same Clang for building any Python extensions you plan to fuzz.
Do not use Apple Clang; Apple Clang does not come with libFuzzer.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
