From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-django-5.2.9
Date: Mon, 29 Dec 2025 20:52:07 +0000
Message-ID: <475149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475149
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`paperless-ngx` fails to build for aarch64-linux due to a test failure in `django`. The propagated failure on Hydra contains other errors than the one seen below, and the `test_crafted_xml_performance` seems to be flaky and only sometimes fails.

~~For some reason, building only the django package directly did not fail, even though it produces an identical derivation hash.~~
Nevermind, now it also fails with the same error (and has a different derivation hash)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317525040

### Relevant log output

```console
FAIL: test_run_formatters_handles_oserror_for_black_path (user_commands.tests.UtilsTests.test_run_formatters_handles_oserror_for_black_path) [PermissionError]
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/user_commands/tests.py", line 584, in test_run_formatters_handles_oserror_for_black_path
    self.assertIn(exception.__qualname__, parsed_error)
    ^^^^^^^
  File "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/case.py", line 1174, in assertIn
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/case.py", line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 'PermissionError' not found in ''

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/case.py", line 58, in testPartExecutor
    yield
  File "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/case.py", line 556, in subTest
    yield
  File "/build/source/tests/user_commands/tests.py", line 578, in test_run_formatters_handles_oserror_for_black_path
    AssertFormatterFailureCaughtContext(
    ^^^^^^^
  File "/build/source/tests/user_commands/utils.py", line 23, in __exit__
    self.test.assertIn("Formatters failed to launch", self.stderr.getvalue())
    ^^^^^^^^^^^^^^^
  File "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/case.py", line 1174, in assertIn
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/case.py", line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 'Formatters failed to launch' not found in ''
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches

### Notify maintainers

@mweinelt @leona-ya @erikarvstedt  @SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475149
