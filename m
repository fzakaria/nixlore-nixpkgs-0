From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: 1.2.14 -> 1.2.15
Date: Thu, 02 Oct 2025 21:22:14 +0000
Message-ID: <447876.c3363122154@nixpkgs.nixlore.dev>
In-Reply-To: <447876@nixpkgs.nixlore.dev>
References: <447876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447876#issuecomment-3363122154
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly there was one Sage test that took a really long time:

```
sage-tests> /nix/store/lmrnl4wfqfq6434bpc3669mpz3zmmhps-sage-10.7/bin/sage -t --long --warn-long 30.0 --random-seed=123754173692708926813411986315264818350 /nix/store/p84dpqv670hls2yramsvhf9hn8yzxm7h-sage-src-10.7/src/sage/rings/tests.py
sage-tests> **********************************************************************
sage-tests> File "/nix/store/p84dpqv670hls2yramsvhf9hn8yzxm7h-sage-src-10.7/src/sage/rings/tests.py", line 469, in sage.rings.tests.?
sage-tests> Warning: slow doctest:
sage-tests>     check_karatsuba_multiplication(QQbar, 3, 3, numtests=2)    # long time, needs sage.rings.number_field
sage-tests> Test ran for 818.58s cpu, 852.85s wall
sage-tests> Check ran for 0.00s cpu, 0.00s wall
sage-tests>     [62 tests, 861.58s wall]
```

Unfortunately it isn't reproducible (even specifying a random seed), so I don't think it's useful to file an upstream bug. It's certainly not caused by the BRiAl update.
