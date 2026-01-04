From: "Jesin" <Jesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Sun, 04 Jan 2026 10:09:10 +0000
Message-ID: <476812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476812
X-GitHub-Login: Jesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to use the sage package on the current nixos-unstable commit fb7944c166a3b630f177938e478f0378e64ce108, for example with `nix-shell -p sage`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/interfaces/macaulay2.py", line 772, in sage.interfaces.macaulay2.Macaulay2.help
Failed example:
    shell = get_test_shell()
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.interfaces.macaulay2.Macaulay2.help[1]>", line 1, in <module>
        shell = get_test_shell()
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 736, in get_test_shell
        app.initialize(argv=[])
        ~~~~~~~~~~~~~~^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/traitlets/config/application.py", line 118, in inner
        return method(app, *args, **kwargs)
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/terminal/ipapp.py", line 286, in initialize
        self.init_shell()
        ~~~~~~~~~~~~~~~^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 832, in init_shell
        self.shell = self.shell_class.instance(
                     ~~~~~~~~~~~~~~~~~~~~~~~~~^
            parent=self,
            ^^^^^^^^^^^^
            config=self.config,
            ^^^^^^^^^^^^^^^^^^^
            profile_dir=self.profile_dir,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
            ipython_dir=self.ipython_dir)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/traitlets/config/configurable.py", line 583, in instance
        inst = cls(*args, **kwargs)
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/terminal/interactiveshell.py", line 984, in __init__
        super().__init__(*args, **kwargs)
        ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/core/interactiveshell.py", line 664, in __init__
        self.init_display_formatter()
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 348, in init_display_formatter
        self._doctest_backend = self._display_manager.switch_backend(backend, shell=self)
                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/rich_output/display_manager.py", line 321, in switch_backend
        self._backend.install(**kwds)
        ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/rich_output/backend_ipython.py", line 60, in install
        from sage.repl.display.formatter import SageDisplayFormatter
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/display/formatter.py", line 66, in <module>
        from IPython.utils.py3compat import unicode_to_str
    ImportError: cannot import name 'unicode_to_str' from 'IPython.utils.py3compat' (/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/utils/py3compat.py)
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 708, in sage.matrix.constructor.options
Failed example:
    shell = get_test_shell()
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.matrix.constructor.options[7]>", line 1, in <module>
        shell = get_test_shell()
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 736, in get_test_shell
        app.initialize(argv=[])
        ~~~~~~~~~~~~~~^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/traitlets/config/application.py", line 118, in inner
        return method(app, *args, **kwargs)
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/terminal/ipapp.py", line 286, in initialize
        self.init_shell()
        ~~~~~~~~~~~~~~~^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 832, in init_shell
        self.shell = self.shell_class.instance(
                     ~~~~~~~~~~~~~~~~~~~~~~~~~^
            parent=self,
            ^^^^^^^^^^^^
            config=self.config,
            ^^^^^^^^^^^^^^^^^^^
            profile_dir=self.profile_dir,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
            ipython_dir=self.ipython_dir)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/traitlets/config/configurable.py", line 583, in instance
        inst = cls(*args, **kwargs)
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/terminal/interactiveshell.py", line 984, in __init__
        super().__init__(*args, **kwargs)
        ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/core/interactiveshell.py", line 664, in __init__
        self.init_display_formatter()
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 348, in init_display_formatter
        self._doctest_backend = self._display_manager.switch_backend(backend, shell=self)
                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/rich_output/display_manager.py", line 321, in switch_backend
        self._backend.install(**kwds)
        ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/rich_output/backend_ipython.py", line 60, in install
        from sage.repl.display.formatter import SageDisplayFormatter
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/display/formatter.py", line 66, in <module>
        from IPython.utils.py3compat import unicode_to_str
    ImportError: cannot import name 'unicode_to_str' from 'IPython.utils.py3compat' (/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/utils/py3compat.py)
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 709, in sage.matrix.constructor.options
Failed example:
    shell.run_cell('%precision 5')
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.matrix.constructor.options[8]>", line 1, in <module>
        shell.run_cell('%precision 5')
        ^^^^^
    NameError: name 'shell' is not defined
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 711, in sage.matrix.constructor.options
Failed example:
    matrix.options.precision
Expected:
    5
Got:
    None
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 713, in sage.matrix.constructor.options
Failed example:
    A = matrix(RR, [[200/3]]); A
Expected:
    [66.667]
Got:
    [66.6666666666667]
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 719, in sage.matrix.constructor.options
Failed example:
    A
Expected:
    [6.66667e+1]
Got:
    [66.6666666666667]
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 722, in sage.matrix.constructor.options
Failed example:
    A
Expected:
    [66.66667]
Got:
    [66.6666666666667]
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/matrix/constructor.pyx", line 725, in sage.matrix.constructor.options
Failed example:
    A
Expected:
    [+66.667]
Got:
    [66.6666666666667]
**********************************************************************
1 item had failures:
   7 of  19 in sage.matrix.constructor.options
    [155 tests, 7 failures, 1.00s wall]
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/misc/sageinspect.py", line 1599, in sage.misc.sageinspect.sage_getargspec
Failed example:
    shell = get_test_shell()
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.misc.sageinspect.sage_getargspec[43]>", line 1, in <module>
        shell = get_test_shell()
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 736, in get_test_shell
        app.initialize(argv=[])
        ~~~~~~~~~~~~~~^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/traitlets/config/application.py", line 118, in inner
        return method(app, *args, **kwargs)
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/terminal/ipapp.py", line 286, in initialize
        self.init_shell()
        ~~~~~~~~~~~~~~~^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 832, in init_shell
        self.shell = self.shell_class.instance(
                     ~~~~~~~~~~~~~~~~~~~~~~~~~^
            parent=self,
            ^^^^^^^^^^^^
            config=self.config,
            ^^^^^^^^^^^^^^^^^^^
            profile_dir=self.profile_dir,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
            ipython_dir=self.ipython_dir)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/traitlets/config/configurable.py", line 583, in instance
        inst = cls(*args, **kwargs)
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/terminal/interactiveshell.py", line 984, in __init__
        super().__init__(*args, **kwargs)
        ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/core/interactiveshell.py", line 664, in __init__
        self.init_display_formatter()
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/interpreter.py", line 348, in init_display_formatter
        self._doctest_backend = self._display_manager.switch_backend(backend, shell=self)
                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/rich_output/display_manager.py", line 321, in switch_backend
        self._backend.install(**kwds)
        ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/rich_output/backend_ipython.py", line 60, in install
        from sage.repl.display.formatter import SageDisplayFormatter
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/repl/display/formatter.py", line 66, in <module>
        from IPython.utils.py3compat import unicode_to_str
    ImportError: cannot import name 'unicode_to_str' from 'IPython.utils.py3compat' (/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/IPython/utils/py3compat.py)
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/misc/sageinspect.py", line 1600, in sage.misc.sageinspect.sage_getargspec
Failed example:
    shell.run_cell(
        'class Foo:\n'
        '    def __call__(self):\n'
        '        return None\n'
        '    def __module__(self):\n'
        '        return "sage.misc.sageinspect"\n'
        '    def _sage_src_(self):\n'
        '        return "the source code string"')
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.misc.sageinspect.sage_getargspec[44]>", line 1, in <module>
        shell.run_cell(
        ^^^^^
    NameError: name 'shell' is not defined
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/misc/sageinspect.py", line 1608, in sage.misc.sageinspect.sage_getargspec
Failed example:
    shell.run_cell('f = Foo()')
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.misc.sageinspect.sage_getargspec[45]>", line 1, in <module>
        shell.run_cell('f = Foo()')
        ^^^^^
    NameError: name 'shell' is not defined
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/misc/sageinspect.py", line 1609, in sage.misc.sageinspect.sage_getargspec
Failed example:
    shell.run_cell('f??')
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 733, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/n8sj8xkifry60p7n9z080vjfhp77p400-python3-3.13.11-env/lib/python3.13/site-packages/sage/doctest/forker.py", line 1157, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.misc.sageinspect.sage_getargspec[46]>", line 1, in <module>
        shell.run_cell('f??')
        ^^^^^
    NameError: name 'shell' is not defined
**********************************************************************
1 item had failures:
   4 of  48 in sage.misc.sageinspect.sage_getargspec
    [402 tests, 4 failures, 33.50s wall]
**********************************************************************
File "/nix/store/lw0qdzrhbnaq9lxzk2gasc96r1m31vah-sage-src-10.7/src/sage/repl/configuration.py", line 15, in sage.repl.configuration
Failed example:
    'sage: [False, True]' in output                                               # needs pexpect
Expected:
    True
Got:
    False
**********************************************************************
1 item had failures:
   1 of   5 in sage.repl.configuration
    [22 tests, 1 failure, 4.39s wall]
```
### Additional context

I cannot tell if https://hydra.nixos.org/search?query=sage actually found the correct package, but a few minutes of browsing the Hydra website did not turn up any better leads.

There is a lot of other test output including other failures, but the submission form has a character limit, so I selected a few representative examples.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre921484.fb7944c166a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/s9brl6fgs2n39hrdggj3144np5zdc8fv-nixos/nixos`

### Notify maintainers

@timokau @7c6f434c @collares

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476812
