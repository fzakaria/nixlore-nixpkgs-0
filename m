From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Thu, 30 Oct 2025 23:11:33 +0000
Message-ID: <442540.c3470664844@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3470664844
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python313.tests.nixenv` and I'm not sure if that's expected.

```
======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/tests/test_python.py", line 42, in test_base_prefix
    self.assertNotEqual(sys.prefix, sys.base_prefix)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '/nix/store/51gis2wxs4zkn8hwdksd9bvn0khsrhrj-python3-3.14.0-env' == '/nix/store/51gis2wxs4zkn8hwdksd9bvn0khsrhrj-python3-3.14.0-env'
```
