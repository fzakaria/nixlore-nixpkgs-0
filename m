From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.uv-build: 0.9.26 -> 0.10.0
Date: Fri, 06 Feb 2026 13:49:36 +0000
Message-ID: <487483.c3860596496@nixpkgs.nixlore.dev>
In-Reply-To: <487483@nixpkgs.nixlore.dev>
References: <487483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487483#issuecomment-3860596496
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` fails due to an unrelated error in `exceptiongroup` on staging.
```py
> =================================== FAILURES ===================================
> ___________________ test_exceptions_mutate_original_sequence ___________________
> tests/test_exceptions.py:885: in test_exceptions_mutate_original_sequence
>     assert repr(excgrp) == (
> E   assert "BaseExceptionGroup('foo', [ValueError(1), KeyboardInterrupt()])" == "BaseExceptionGroup('foo', [ValueError(1), KeyboardInterrupt(), KeyError('bar')])"
> E     
> E     - BaseExceptionGroup('foo', [ValueError(1), KeyboardInterrupt(), KeyError('bar')])
> E     ?                                                              -----------------
> E     + BaseExceptionGroup('foo', [ValueError(1), KeyboardInterrupt()])

```

which blocks building the `built-by-uv` package, but `python3Packages.cryptography` builds just fine.
