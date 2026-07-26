From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: use threaded ntl on darwin but patch to appease linker
Date: Sun, 26 Jul 2026 22:49:33 +0000
Message-ID: <546056.c5085769204@nixpkgs.nixlore.dev>
In-Reply-To: <546056@nixpkgs.nixlore.dev>
References: <546056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546056#issuecomment-5085769204
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit a new error in sage tests I've not seen before. No segfaults or infinite hangs this time. Looking more closely.
```
  File "/nix/store/54zjs902y5yfp7996s1nbc92q53gzhy0-python3-3.14.6-env/lib/python3.14/site-packages/sage/interfaces/maxima_lib.py", line 236, in <module>
    ecl_eval("#$%s$" % l)
    ~~~~~~~~^^^^^^^^^^^^^
  File "sage/libs/ecl.pyx", line 1334, in sage.libs.ecl.ecl_eval
    cpdef EclObject ecl_eval(str s):
  File "sage/libs/ecl.pyx", line 1361, in sage.libs.ecl.ecl_eval
    raise
  File "sage/libs/ecl.pyx", line 1357, in sage.libs.ecl.ecl_eval
    o = ecl_safe_eval(python_to_ecl(s, True))
  File "sage/libs/ecl.pyx", line 324, in sage.libs.ecl.ecl_safe_eval
    raise RuntimeError("ECL says: {}".format(message))
RuntimeError: ECL says: Cannot open #P"/nix/var/nix/builds/nix-18602-2117982833/sage-home/.maxima/binary/5_49_0/ecl/26_5_5/share/linearalgebra/linalg-extra.c".
C library error: No such file or directory
while evaluating #$load(simplify_sum)$

../../../../store/maqm9y85p7mcg6ywhsqvrf9m0bg8krii-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=114067986379275226141210994660342515875 /nix/store/m908n88pdqn4qk5zqpsja0250z7irbi4-sage-src-10.9/src/sage/algebras/lie_algebras/classical_lie_algebra.py
**********************************************************************

```
