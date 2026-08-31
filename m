From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.tests.{plain-venv,nixenv}
Date: Mon, 31 Aug 2026 21:47:15 +0000
Message-ID: <558576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558576
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix-build -A python3.tests.plain-venv` or `nix-build -A python3.tests.nixenv`, respectively.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/7wpsh5qs6iw3059rhigk8hz8x4vwmaxd-python3-3.14.7-tests-plain-venv.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/50k0l3gwxfcrbvwplg4wvhwvdgcs0bl9-python3-3.14.7-tests-plain-venv
       Last 23 log lines:
       > test_base_prefix (test_python.TestCasePython.test_base_prefix) ... FAIL
       > test_interpreter (test_python.TestCasePython.test_interpreter) ... ok
       > test_prefix (test_python.TestCasePython.test_prefix) ... ok
       > test_python_version (test_python.TestCasePython.test_python_version) ... ok
       > test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped 'sys.real_prefix is only set by virtualenv in case of Python 2.'
       > test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok
       >
       > ======================================================================
       > FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/tests/test_python.py", line 49, in test_base_prefix
       >     self.assertEqual(sys.base_prefix, sysconfig.get_config_var('prefix'))
       >     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AssertionError: '/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7' != '/nix/store/kffkr4kh0mgijpmakcn5a6gjinfgqncl-python3-3.14.7-venv'
       > - /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7
       > + /nix/store/kffkr4kh0mgijpmakcn5a6gjinfgqncl-python3-3.14.7-venv
       > 
       >
       > ----------------------------------------------------------------------
       > Ran 6 tests in 0.002s
       >
       > FAILED (failures=1, skipped=1)
       For full logs, run:
         nix log /nix/store/7wpsh5qs6iw3059rhigk8hz8x4vwmaxd-python3-3.14.7-tests-plain-venv.drv
error: Cannot build '/nix/store/sp6lh8shyc91h1jwj61fprfzd77lnrf7-python3-3.14.7-tests-nixenv.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8hmv9724gx2zxn3nkr4r2v2vyzxv9s1i-python3-3.14.7-tests-nixenv
       Last 20 log lines:
       > test_base_prefix (test_python.TestCasePython.test_base_prefix) ... FAIL
       > test_interpreter (test_python.TestCasePython.test_interpreter) ... ok
       > test_prefix (test_python.TestCasePython.test_prefix) ... ok
       > test_python_version (test_python.TestCasePython.test_python_version) ... ok
       > test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped 'sys.real_prefix is only set by virtualenv in case of Python 2.'
       > test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok
       >
       > ======================================================================
       > FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/tests/test_python.py", line 47, in test_base_prefix
       >     self.assertNotEqual(sys.base_prefix, sysconfig.get_config_var('prefix'))
       >     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AssertionError: '/nix/store/l6bnw5iiw0md9avn7i6xw0ahi1s2474n-python3-3.14.7-env' == '/nix/store/l6bnw5iiw0md9avn7i6xw0ahi1s2474n-python3-3.14.7-env'
       >
       > ----------------------------------------------------------------------
       > Ran 6 tests in 0.003s
       >
       > FAILED (failures=1, skipped=1)
       For full logs, run:
         nix log /nix/store/sp6lh8shyc91h1jwj61fprfzd77lnrf7-python3-3.14.7-tests-nixenv.drv
```

### Additional context

I'm not sure what the logic of these tests is, but it would be nice to get them fixed before reviewing https://github.com/NixOS/nixpkgs/pull/558534 .

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2, NixOS, 26.11 (Zokor), 26.11.20260831.5fa2004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5vgwp4bafaj5gvzfmds846lvgj0slmg9-source`


### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558576
