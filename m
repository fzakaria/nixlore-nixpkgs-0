From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monosat: fix build with cmake4
Date: Sat, 25 Oct 2025 17:57:11 +0000
Message-ID: <455590.c3446973154@nixpkgs.nixlore.dev>
In-Reply-To: <455590@nixpkgs.nixlore.dev>
References: <455590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455590#issuecomment-3446973154
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455590`
Commit: [`89420eeaa15c6b5cab9d4058166db6020fbbbe56`](https://github.com/NixOS/nixpkgs/commit/89420eeaa15c6b5cab9d4058166db6020fbbbe56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89420eeaa15c6b5cab9d4058166db6020fbbbe56..pull/455590/head))
Merge: [`db472cb8e410041c79f7e4596622d23ddd2b78cd`](https://github.com/NixOS/nixpkgs/commit/db472cb8e410041c79f7e4596622d23ddd2b78cd)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18806415640

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.monosat
- python313Packages.monosat.dist

  :white_check_mark: 1 package built:

- monosat

---

Error logs: `x86_64-linux`

python312Packages.monosat
<pre>
def addBinaryClause( S ,  lit1 ,  lit2 ):
    &quot;&quot;&quot;Cython signature: bint addBinaryClause(void* S, int lit1, int lit2)&quot;&quot;&quot;

    assert isinstance(lit1, (int, long)), &#x27;arg lit1 wrong type&#x27;
                                  ^
------------------------------------------------------------

monosat/monosat_p.pyx:174:34: undeclared name not builtin: long
Traceback (most recent call last):
  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s857kqbrwws54bcm5h4q80l4mgxmhh5k-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
  File &quot;/nix/store/s857kqbrwws54bcm5h4q80l4mgxmhh5k-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

python313Packages.monosat
<pre>  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     include_dirs=[&quot;.&quot;, package_dir, package_dir + &quot;/monosat&quot;, monosat_path],
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     libraries=[&quot;monosat&quot;],
                                     ^^^^^^^^^^^^^^^^^^^^^^
                                     language=&quot;c&quot;, extra_compile_args=[&quot;-DNDEBUG&quot;, &quot;-O3&quot;]
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     )], include_path=[package_dir, package_dir + &quot;/monosat&quot;], gdb_debug=True),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y72mmp3vzfskqdhg70jrhpb2dfz3g0ni-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/y72mmp3vzfskqdhg70jrhpb2dfz3g0ni-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.monosat
- python313Packages.monosat.dist

  :white_check_mark: 1 package built:

- monosat

---

Error logs: `aarch64-linux`

python312Packages.monosat
<pre>
def addBinaryClause( S ,  lit1 ,  lit2 ):
    &quot;&quot;&quot;Cython signature: bint addBinaryClause(void* S, int lit1, int lit2)&quot;&quot;&quot;

    assert isinstance(lit1, (int, long)), &#x27;arg lit1 wrong type&#x27;
                                  ^
------------------------------------------------------------

monosat/monosat_p.pyx:174:34: undeclared name not builtin: long
Traceback (most recent call last):
  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fd603dz6gh12mxrza1f4lm3pqp4jgfbg-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
  File &quot;/nix/store/fd603dz6gh12mxrza1f4lm3pqp4jgfbg-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

python313Packages.monosat
<pre>  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     include_dirs=[&quot;.&quot;, package_dir, package_dir + &quot;/monosat&quot;, monosat_path],
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     libraries=[&quot;monosat&quot;],
                                     ^^^^^^^^^^^^^^^^^^^^^^
                                     language=&quot;c&quot;, extra_compile_args=[&quot;-DNDEBUG&quot;, &quot;-O3&quot;]
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     )], include_path=[package_dir, package_dir + &quot;/monosat&quot;], gdb_debug=True),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jsg0i00rlqfimbpg0642pifx15z6wrch-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/jsg0i00rlqfimbpg0642pifx15z6wrch-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.monosat
- python313Packages.monosat.dist

  :white_check_mark: 1 package built:

- monosat

---

Error logs: `x86_64-darwin`

python312Packages.monosat
<pre>
def addBinaryClause( S ,  lit1 ,  lit2 ):
    &quot;&quot;&quot;Cython signature: bint addBinaryClause(void* S, int lit1, int lit2)&quot;&quot;&quot;

    assert isinstance(lit1, (int, long)), &#x27;arg lit1 wrong type&#x27;
                                  ^
------------------------------------------------------------

monosat/monosat_p.pyx:174:34: undeclared name not builtin: long
Traceback (most recent call last):
  File &quot;/nix/build/nix-13242-3973962235/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/6x942qs697r2qvby07r53izkh0ga7vgd-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
  File &quot;/nix/store/6x942qs697r2qvby07r53izkh0ga7vgd-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

python313Packages.monosat
<pre>  File &quot;/nix/build/nix-13242-3973962236/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     include_dirs=[&quot;.&quot;, package_dir, package_dir + &quot;/monosat&quot;, monosat_path],
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     libraries=[&quot;monosat&quot;],
                                     ^^^^^^^^^^^^^^^^^^^^^^
                                     language=&quot;c&quot;, extra_compile_args=[&quot;-DNDEBUG&quot;, &quot;-O3&quot;]
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     )], include_path=[package_dir, package_dir + &quot;/monosat&quot;], gdb_debug=True),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wizjjyflmx71h66vdqjsjxachqap50s1-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/wizjjyflmx71h66vdqjsjxachqap50s1-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.monosat
- python313Packages.monosat.dist

  :white_check_mark: 1 package built:

- monosat

---

Error logs: `aarch64-darwin`

python312Packages.monosat
<pre>
def addBinaryClause( S ,  lit1 ,  lit2 ):
    &quot;&quot;&quot;Cython signature: bint addBinaryClause(void* S, int lit1, int lit2)&quot;&quot;&quot;

    assert isinstance(lit1, (int, long)), &#x27;arg lit1 wrong type&#x27;
                                  ^
------------------------------------------------------------

monosat/monosat_p.pyx:174:34: undeclared name not builtin: long
Traceback (most recent call last):
  File &quot;/nix/build/nix-23950-1212782470/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/z1hcr7skc9zpdk4kvlv2gbdn7g7lwwrd-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
  File &quot;/nix/store/z1hcr7skc9zpdk4kvlv2gbdn7g7lwwrd-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

python313Packages.monosat
<pre>  File &quot;/nix/build/nix-23950-1212782471/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     include_dirs=[&quot;.&quot;, package_dir, package_dir + &quot;/monosat&quot;, monosat_path],
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     libraries=[&quot;monosat&quot;],
                                     ^^^^^^^^^^^^^^^^^^^^^^
                                     language=&quot;c&quot;, extra_compile_args=[&quot;-DNDEBUG&quot;, &quot;-O3&quot;]
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     )], include_path=[package_dir, package_dir + &quot;/monosat&quot;], gdb_debug=True),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ivlb817c3w105xzmic5m0i0p26zf1jfa-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/ivlb817c3w105xzmic5m0i0p26zf1jfa-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>
