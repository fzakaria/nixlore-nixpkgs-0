From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Sat, 22 Nov 2025 09:08:07 +0000
Message-ID: <426611.c3566243694@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3566243694
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it also fail if you apply #461974 and #461975 too?

failed:
```
error: builder for '/nix/store/7wf7sgr3mmgwn6nbm5z90rq66q48bry2-python3.13-pyarrow-22.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       > /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
       > ----------------------------- Captured stderr call -----------------------------
       > Traceback (most recent call last):
       >   File "<string>", line 12, in <module>
       >     assert False, "Should have raised exception"
       >            ^^^^^
       > AssertionError: Should have raised exception
       > =============================== warnings summary ===============================
       > pyarrow/tests/test_substrait.py::test_named_table_invalid_table_name
       >   /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: 'pyarrow._substrait._create_named_table_provider'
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
       > FAILED pyarrow/tests/test_orc.py::test_timezone_absent - subprocess.CalledProcessError: Command '['/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13', '-c', 'if 1:\n        import os\n        os.environ[\'TZDIR\'] = \'/nix/var/nix/builds/nix-build-python3.13-pyarrow-22.0.0.drv-0/b/pytest-of-_nixbld1/pytest-0/test_timezone_absent0/zoneinfo\'\n\n        from pyarrow import orc\n        orc_file = orc.ORCFile(\'/nix/var/nix/builds/nix-build-python3.13-pyarrow-22.0.0.drv-0/b/source/python/pyarrow/tests/data/orc/TestOrcFile.testDate1900.orc\')\n        try:\n            orc_file.read()\n        except Exception as e:\n            assert "zoneinfo/US/Pacific" in str(e), e\n        else:\n            assert False, "Should have raised exception"\n    ']' returned non-zero exit status 1.
       > = 1 failed, 7549 passed, 364 skipped, 93 deselected, 16 xfailed, 2 xpassed, 1 warning in 92.40s (0:01:32) =
       For full logs, run 'nix log /nix/store/7wf7sgr3mmgwn6nbm5z90rq66q48bry2-python3.13-pyarrow-22.0.0.drv'.

```
