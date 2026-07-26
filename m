From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: 3.5.0 -> 3.6.0
Date: Sun, 26 Jul 2026 17:43:37 +0000
Message-ID: <538506.c5084648285@nixpkgs.nixlore.dev>
In-Reply-To: <538506@nixpkgs.nixlore.dev>
References: <538506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538506#issuecomment-5084648285
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank The Sage test `src/sage/rings/polynomial/multi_polynomial_libsingular.pyx` now permafails on my x86_64-linux computer (see below), and I've bisected it to this PR (Flint 3.6.0 upgrade). Any chance you know what's happening?
```
/nix/store/xpcaiyslhzqq4ri2nswjwhk9sfpwdjgv-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=155598633121339261393225120628789230453 /nix/store/acgrbzkp5jv9xj0mfx7mxqnpkmqx9qxj-sage-src-10.9/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx
**********************************************************************
File "/nix/store/acgrbzkp5jv9xj0mfx7mxqnpkmqx9qxj-sage-src-10.9/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx", line 4602, in sage.rings.polynomial.multi_polynomial_libsingular.MPolynomial_libsingular.factor
Failed example:
    alarm(0.5); h = (x^2^n-y^2^n).factor()
Expected:
    Traceback (most recent call last):
    ...
    AlarmInterrupt
Got:
    <BLANKLINE>
**********************************************************************
File "/nix/store/acgrbzkp5jv9xj0mfx7mxqnpkmqx9qxj-sage-src-10.9/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx", line 4606, in sage.rings.polynomial.multi_polynomial_libsingular.MPolynomial_libsingular.factor
Failed example:
    alarm(0.5); h = (x^2^n-y^2^n).factor()
Expected:
    Traceback (most recent call last):
    ...
    AlarmInterrupt
Got:
    <BLANKLINE>
...
```
(Maybe https://github.com/sagemath/sage/issues/40988 is related)
