From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.11.0 -> 9.13.0
Date: Mon, 10 Aug 2026 09:59:41 +0000
Message-ID: <549154.c5238681191@nixpkgs.nixlore.dev>
In-Reply-To: <549154@nixpkgs.nixlore.dev>
References: <549154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549154#issuecomment-5238681191
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: installCheckPhase
Executing udevCheckPhase
Finished udevCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1

*
* Running test
*

[  17.6s] 397/397 tests completed

======================================================================
ERROR: calibre.test_build.BuildTest.test_feedparser
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/calibre-9.13.0/src/calibre/test_build.py", line 529, in test_feedparser
    import feedparser_sgmllib as sgmllib
ModuleNotFoundError: No module named 'feedparser_sgmllib'


Ran 397 tests in 17.7s
OK: 385  FAIL: 0  ERROR: 1  SKIP: 11
```

Likely caused by https://github.com/kovidgoyal/calibre/commit/d01f57527db17c7e784ee39d6b846ad8c98f399e and https://github.com/python-syndication/feedparser-sgmllib/releases/tag/v2.0.0, may need repackaging `python3Packages.sgmllib3k` or possibly packaging both side by side not to break packages that depend on the old import name.
