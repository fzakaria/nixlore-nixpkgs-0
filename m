From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zodb: relax setuptools version requirement
Date: Tue, 07 Jul 2026 17:46:12 +0000
Message-ID: <539339.r4647613815@nixpkgs.nixlore.dev>
In-Reply-To: <539339@nixpkgs.nixlore.dev>
References: <539339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539339#pullrequestreview-4647613815
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonRelaxDeps` not working on `setuptools` is a known thing :)

Is this normal?
```
Running zope.testrunner.layer.UnitTests tests:
  Set up zope.testrunner.layer.UnitTests in 0.000 seconds.
Exception in thread T0:
Traceback (most recent call last):
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/threading.py", line 1082, in _bootstrap_inner
    self._context.run(self.run)
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/threading.py", line 1024, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/7vmypjrl5h8xdfb6l3x16h6yyhafp8rx-python3.14-zodb-6.3/lib/python3.14/site-packages/ZODB/tests/racetest.py", line 526, in _run
    f(self, tx, *argv, **kw)
  File "/nix/store/7vmypjrl5h8xdfb6l3x16h6yyhafp8rx-python3.14-zodb-6.3/lib/python3.14/site-packages/ZODB/tests/test_racetest.py", line 104, in tg_test_function
    raise ValueError(str(tx))
ValueError: 0
The following test left new threads behind:
test_thread_unfinished (ZODB.tests.test_racetest.TestWorkGroupTests.test_thread_unfinished)
New thread(s): [<Daemon(T2, started daemon 140737179006656)>]
  Ran 1007 tests with 0 failures, 0 errors and 8 skipped in 47.581 seconds.
Running .repozo tests:
  Tear down zope.testrunner.layer.UnitTests in 0.000 seconds.
  Set up .repozo in 0.000 seconds.
  Ran 1 tests with 0 failures, 0 errors and 0 skipped in 0.746 seconds.
Tearing down left over layers:
  Tear down .repozo in 0.000 seconds.
Total: 1008 tests, 0 failures, 0 errors and 8 skipped in 48.416 seconds.
```
