From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3.13-twisted: Unit test failures
Date: Fri, 02 Jan 2026 17:19:14 +0000
Message-ID: <476305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476305
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempting an installation of Python3.13-twisted results in unit test failures causing package to not be installed

### Steps to reproduce

Attempt to install Python3.13-twisted (depended upon by urlscan, glances, etc...). Unit test failure.

### Expected behaviour

All tests should succeed.

### Screenshots

_No response_

### Relevant log output

```console
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/test/test_tcp_internals.py", line 304, in test_acceptScaling
    self.assertEqual(port.numberAccepts, 1)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/trial/_synctest.py", line 444, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/unittest/case.py", line 907, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/unittest/case.py", line 900, in _baseAssertEqual
    raise self.failureException(msg)
twisted.trial.unittest.FailTest: 21 != 1

twisted.test.test_tcp_internals.SelectReactorTests.test_acceptScaling
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/test_tcp.py", line 2867, in test_fullWriteBuffer
    self.runAbortTest(StreamingProducerClient, NoReadServer)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/test_tcp.py", line 2763, in runAbortTest
    reactor = runProtocolsWithReactor(self, server, client, self.endpoints)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/connectionmixins.py", line 177, in runProtocolsWithReactor
    reactorBuilder.runReactor(reactor)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/reactormixins.py", line 352, in runReactor
    raise TestTimeoutError(f"reactor still running after {timeout} seconds")
twisted.internet.test.reactormixins.TestTimeoutError: reactor still running after 120.0 seconds

twisted.internet.test.test_tcp.AbortConnectionTests_AsyncioSelectorReactorTests.test_fullWriteBuffer
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/test_tcp.py", line 2839, in test_resumeProducingAbort
    self.runAbortTest(ProducerAbortingClient, ConnectableProtocol)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/test_tcp.py", line 2763, in runAbortTest
    reactor = runProtocolsWithReactor(self, server, client, self.endpoints)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/connectionmixins.py", line 177, in runProtocolsWithReactor
    reactorBuilder.runReactor(reactor)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/reactormixins.py", line 352, in runReactor
    raise TestTimeoutError(f"reactor still running after {timeout} seconds")
twisted.internet.test.reactormixins.TestTimeoutError: reactor still running after 120.0 seconds

twisted.internet.test.test_tcp.AbortConnectionTests_AsyncioSelectorReactorTests.test_resumeProducingAbort
twisted.internet.test.test_tcp.AbortConnectionTests_SelectReactorTests.test_resumeProducingAbort
twisted.internet.test.test_tcp.AbortConnectionTests_ThreadedSelectReactorTests.test_resumeProducingAbort
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/test_tcp.py", line 2852, in test_resumeProducingAbortLater
    return self.runAbortTest(
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/test_tcp.py", line 2763, in runAbortTest
    reactor = runProtocolsWithReactor(self, server, client, self.endpoints)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/connectionmixins.py", line 177, in runProtocolsWithReactor
    reactorBuilder.runReactor(reactor)
  File "/nix/store/n46d8rzbgxh1afrazk7ghzzqyzqdins4-python3.13-twisted-25.5.0/lib/python3.13/site-packages/twisted/internet/test/reactormixins.py", line 352, in runReactor
    raise TestTimeoutError(f"reactor still running after {timeout} seconds")
twisted.internet.test.reactormixins.TestTimeoutError: reactor still running after 120.0 seconds

twisted.internet.test.test_tcp.AbortConnectionTests_AsyncioSelectorReactorTests.test_resumeProducingAbortLater
twisted.internet.test.test_tcp.AbortConnectionTests_ThreadedSelectReactorTests.test_resumeProducingAbortLater
-------------------------------------------------------------------------------
Ran 11161 tests in 889.513s

FAILED (skips=968, failures=1, errors=6, successes=10186)
```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/vijw5rjhnmvcy4f1h36ipb05vwf3m9lb-nix-info
copying path '/nix/store/vijw5rjhnmvcy4f1h36ipb05vwf3m9lb-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476305
