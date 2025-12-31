From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-pyarrow on master on darwin
Date: Wed, 31 Dec 2025 09:38:12 +0000
Message-ID: <475525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475525
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

update nixpkgs to master
```
error: Cannot build '/nix/store/2l8ljkps5dpgyqjq67w8acyisn2y03vb-python3.13-pyarrow-22.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4pj8lc8j9f7hfskv1bs57fxkkfs6vygk-python3.13-pyarrow-22.0.0
         /nix/store/d77h1w3k3yd42anb0icf775p156pi6py-python3.13-pyarrow-22.0.0-dist
       Last 25 log lines:
       >
       > /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/subprocess.py:577: CalledProcessError
       > ----------------------------- Captured stderr call -----------------------------
       > Traceback (most recent call last):
       >   File "<string>", line 12, in <module>
       >     assert False, "Should have raised exception"
       >            ^^^^^
       > AssertionError: Should have raised exception
       > =============================== warnings summary ===============================
       > pyarrow/tests/test_substrait.py::test_named_table_invalid_table_name
       >   /nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: 'pyarrow._substrait._create_named_table_provider'
       >
       >   Traceback (most recent call last):
       >     File "/nix/var/nix/builds/nix-64056-2688109104/source/python/pyarrow/tests/test_substrait.py", line 251, in table_provider
       >       raise Exception("Unrecognized table name")
       >   Exception: Unrecognized table name
       >
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED pyarrow/tests/test_orc.py::test_timezone_absent - subprocess.CalledProcessError: Command '['/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13', '-c', 'if 1:\n        import os\n        os.environ[\'TZDIR\'] = \'/nix/var/nix/builds/nix-64056-2688109104/pytest-of-_nixbld1/pytest-0/test_timezone_absent0/zoneinfo\'\n\n        from pyarrow import orc\n        orc_file = orc.ORCFile(\'/nix/var/nix/builds/nix-64056-2688109104/source/python/pyarrow/tests/data/orc/TestOrcFile.testDate1900.orc\')\n        try:\n            orc_file.read()\n        except Exception as e:\n            assert "zoneinfo/US/Pacific" in str(e), e\n        else:\n            assert False, "Should have raised exception"\n    ']' returned non-zero exit status 1.
       > = 1 failed, 7553 passed, 360 skipped, 93 deselected, 16 xfailed, 2 xpassed, 1 warning in 178.35s (0:02:58) =
       For full logs, run:
         nix log /nix/store/2l8ljkps5dpgyqjq67w8acyisn2y03vb-python3.13-pyarrow-22.0.0.drv

```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

TODO: Hydra search is broken. it returned 500

### Relevant log output
```console
with Popen(*popenargs, **kwargs) as process:
            try:
                stdout, stderr = process.communicate(input, timeout=timeout)
            except TimeoutExpired as exc:
                process.kill()
                if _mswindows:
                    # Windows accumulates the output in a single blocking
                    # read() call run on child threads, with the timeout
                    # being done in a join() on those threads.  communicate()
                    # _after_ kill() is required to collect that and add it
                    # to the exception.
                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13', '-c', 'if 1:\n        import os\n        os.environ[\'TZDIR\'] = \'/nix/var/>

/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/subprocess.py:577: CalledProcessError
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "<string>", line 12, in <module>
    assert False, "Should have raised exception"
           ^^^^^
AssertionError: Should have raised exception
=============================== warnings summary ===============================
pyarrow/tests/test_substrait.py::test_named_table_invalid_table_name
  /nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: 'pyarrow._substrait._>
  
  Traceback (most recent call last):
    File "/nix/var/nix/builds/nix-64056-2688109104/source/python/pyarrow/tests/test_substrait.py", line 251, in table_provider
      raise Exception("Unrecognized table name")
  Exception: Unrecognized table name
  
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyarrow/tests/test_orc.py::test_timezone_absent - subprocess.CalledProcessError: Command '['/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13', '-c', 'if 1:\n        import os\n  >
= 1 failed, 7553 passed, 360 skipped, 93 deselected, 16 xfailed, 2 xpassed, 1 warning in 178.35s (0:02:58) =
lines 3783-3839/3839 (END)
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source`

### Notify maintainers

@veprbl @cpcloud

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475525
