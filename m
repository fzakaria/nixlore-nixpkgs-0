From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jrnl
Date: Fri, 02 Jan 2026 10:09:17 +0000
Message-ID: <476190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476190
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

just
```nix
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [jrnl];
}
```
basically the problem is that python tests fail
the problem shows up in this nixpkgs commit : cad22e7d996aea55ecab064e84834289143e44a0

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.13.11, pytest-7.4.4, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: bdd-7.1.2, xdist-3.8.0
^Mcreated: 8/8 workers^Minitialized: 1/8 workers^Minitialized: 2/8 workers^Minitialized: 3/8 workers^Minitialized: 4/8 workers^Minitialized: 5/8 workers^Minitialized: 6/8 workers^Minitialized: 7/8 workers^Minitialized: 8/8 workers^Mready: 1/8 workers      ^Mready: 2/8 workers^Mready: 3/8 workers^Mready: 4/8 workers^Mcollecting: 1/8 workers^Mcollecting: 2/8 workers^Mcollecting: 2/8 workers^Mcollecting: 2/8 workers^Mcollecting: 3/8 workers^Mcollecting: 3/8 workers^Mcollecting: 4/8 workers^Mcollecting: 5/8 workers^Mcollecting: 6/8 workers^Mcollecting: 6/8 workers^Mcollecting: 7/8 workers^M8 workers [685 items]  
........................................................s......sss..ss... [  9%]
........................................................................ [ 20%]
............s.......................................ssss................ [ 31%]
......................................................................... [ 41%]
................F......................................................... [ 52%]
.......................................................................... [ 63%]
......................................................................... [ 74%]
........................................................................ [ 84%]
...........s..s...s..s...........................s..s..s.sssssssssssssss [ 95%]
ssss.s...................s..s.                                           [100%]
=================================== FAILURES ===================================
_____________ test_override_configured_linewrap_with_a_value_of_23 _____________
[gw6] linux -- Python 3.13.11 /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13
Traceback (most recent call last):
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/runner.py", line 341, in from_call
    result: Optional[TResult] = func()
                                ~~~~^^
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/runner.py", line 262, in <lambda>
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
            ~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512, in __call__
    return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 167, in _multicall
    raise exception
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
    teardown.throw(exception)
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 53, in run_old_style_hookwrapper
    return result.get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_result.py", line 103, in get_result
    raise exc.with_traceback(tb)
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 38, in run_old_style_hookwrapper
    res = yield
          ^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
    teardown.throw(exception)
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 53, in run_old_style_hookwrapper
    return result.get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_result.py", line 103, in get_result
    raise exc.with_traceback(tb)
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 38, in run_old_style_hookwrapper
    res = yield
          ^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
    teardown.throw(exception)
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 53, in run_old_style_hookwrapper
    return result.get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_result.py", line 103, in get_result
    raise exc.with_traceback(tb)
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 38, in run_old_style_hookwrapper
    res = yield
          ^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
    teardown.throw(exception)
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 53, in run_old_style_hookwrapper
    return result.get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_result.py", line 103, in get_result
    raise exc.with_traceback(tb)
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 38, in run_old_style_hookwrapper
    res = yield
          ^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
    teardown.throw(exception)
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 53, in run_old_style_hookwrapper
    return result.get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_result.py", line 103, in get_result
    raise exc.with_traceback(tb)
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 38, in run_old_style_hookwrapper
    res = yield
          ^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/runner.py", line 177, in pytest_runtest_call
    raise e
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/runner.py", line 169, in pytest_runtest_call
    item.runtest()
    ~~~~~~~~~~~~^^
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/python.py", line 1792, in runtest
    self.ihook.pytest_pyfunc_call(pyfuncitem=self)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512, in __call__
    return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 167, in _multicall
    raise exception
  File "/nix/store/v63aygffac9q7015vppp57mcsiccb4f6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/python.py", line 194, in pytest_pyfunc_call
    result = testfunction(**testargs)
  File "/nix/store/yn2frh5nai5rly6wp00kin3igzc9c88d-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py", line 271, in scenario_wrapper
    _execute_scenario(feature, scenario, request)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yn2frh5nai5rly6wp00kin3igzc9c88d-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py", line 243, in _execute_scenario
    _execute_step_function(request, scenario, step, step_func_context)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yn2frh5nai5rly6wp00kin3igzc9c88d-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py", line 209, in _execute_step_function
    return_value = call_fixture_func(fixturefunc=context.step_func, request=request, kwargs=kwargs)
  File "/nix/store/dwwsr3rw8vcsjz3aws12wmmnbnwc9088-python3.13-pytest-7.4.4/lib/python3.13/site-packages/_pytest/fixtures.py", line 902, in call_fixture_func
    fixture_result = fixturefunc(**kwargs)
  File "/build/source/tests/lib/then_steps.py", line 89, in output_should_be
    assert actual == expected
AssertionError: assert '┎─────╮2013-...────────────┘' == '┎─────╮2013-...────────────┘'
  Skipping 47 identical leading characters in diff, use -v to show
  Skipping 72 identical trailing characters in diff, use -v to show
    
  - ┃ fir st  ent ry.     │
  ?         -
  + ┃ fir st ent ry.      │
  ?                      +...
  
  ...Full output truncated (10 lines hidden), use '-vv' to show
=========================== short test summary info ============================
FAILED tests/bdd/test_features.py::test_override_configured_linewrap_with_a_value_of_23 - AssertionError: assert '┎─────╮2013-...────────────┘' == '┎─────╮2013-...──...
================== 1 failed, 644 passed, 40 skipped in 10.57s ==================
lines 6-220/220 (END)
```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`
```
### Notify maintainers

@umazalakain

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476190
