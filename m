From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy_2: fix for test failure on i686
Date: Wed, 22 Jul 2026 09:04:23 +0000
Message-ID: <544098.c5043948809@nixpkgs.nixlore.dev>
In-Reply-To: <544098@nixpkgs.nixlore.dev>
References: <544098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544098#issuecomment-5043948809
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `[14]: 1.2066478037803732e+18 (ACTUAL), 1.2066478037803735e+18 (DESIRED)` looks close enough to me, what's up?

Those two values are adjacent floats, there's no representable float between them:

```
>>> a, d = 1.2066478037803732e+18, 1.2066478037803735e+18
>>> d - a
256.0
>>> math.ulp(a)
256.0
>>> math.nextafter(a, math.inf) == d
True
```

So the results agree as closely as two unequal floats can. The test fails because `assert_almost_equal(decimal=7)` uses an absolute tolerance of `1.5e-7`, which at `1e18` magnitude is only satisfiable by bit-identical results. On x86_64 that holds because SSE2 is baseline and every float op rounds once, deterministically, so both code paths produce the same bits. Baseline i686 has no SSE2, so GCC emits x87 code, which computes in 80-bit registers and rounds to 64-bit only when spilling, so different code paths can land 1 ULP apart.
