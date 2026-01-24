From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-pyarrow on darwin
Date: Sat, 24 Jan 2026 02:06:46 +0000
Message-ID: <483241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483241
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

have shell-gpt:

nixpkgs commit b579d443b37c9c5373044201ea77604e37e748c8 nixpkgs-unstable
```
┃    │                    ┌─ ⚠ python3.13-pyarrow-22.0.0 failed with exit code 1 after ⏱ 5m29s
┃    │                 ┌─ ⏸ python3.13-datasets-4.0.0
┃    │              ┌─ ⏸ python3.13-tokenizers-0.22.2
┃    │           ┌─ ⏸ python3.13-anthropic-0.75.0
┃    │        ┌─ ⏸ python3.13-instructor-1.11.3
┃    │     ┌─ ⏸ shell-gpt-1.4.5

```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job
https://hydra.nixos.org/build/319609556

### Relevant log output
```console
error: builder for '/nix/store/bqsmdbqb1chm6dn4frsqp5zab4ljpyd1-python3.13-pyarrow-22.0.0.drv' failed with exit code 1;
       last 25 log lines:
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
       >     File "/nix/var/nix/builds/nix-build-python3.13-pyarrow-22.0.0.drv-0/b/source/python/pyarrow/tests/test_substrait.py", line 251, in table_provider
       >       raise Exception("Unrecognized table name")
       >   Exception: Unrecognized table name
       >
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED pyarrow/tests/test_orc.py::test_timezone_absent - subprocess.CalledProcessError: Command '['/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13', '-c', 'if 1:\n        import os\n        os.environ[\'TZDIR\'] = \'/nix/var/nix/builds/nix-build-python3.13-pyarrow-22.0.0.drv-0/b/pytest-of-_nixbld10/pytest-0/test_timezone_absent0/zoneinfo\'\n\n        from pyarrow import orc\n        orc_file = orc.ORCFile(\'/nix/var/nix/builds/nix-build-python3.13-pyarrow-22.0.0.drv-0/b/source/python/pyarrow/tests/data/orc/TestOrcFile.testDate1900.orc\')\n        try:\n            orc_file.read()\n        except Exception as e:\n            assert "zoneinfo/US/Pacific" in str(e), e\n        else:\n            assert False, "Should have raised exception"\n    ']' returned non-zero exit status 1.
       > = 1 failed, 7553 passed, 360 skipped, 93 deselected, 16 xfailed, 2 xpassed, 1 warning in 145.87s (0:02:25) =
       For full logs, run 'nix log /nix/store/bqsmdbqb1chm6dn4frsqp5zab4ljpyd1-python3.13-pyarrow-22.0.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/user/.config/nix/nix.conf:/Users/user/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/98457fs34arnx4davas2zcsnb5lzcjsp-lix-2.93.3/share`
 - nixpkgs: `/nix/store/0fss98zylksrdnrqsws3ml39y5lwzvxj-source`

### Notify maintainers

@veprbl @cpcloud

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483241
