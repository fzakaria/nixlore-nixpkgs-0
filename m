From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cantarell-fonts
Date: Sat, 27 Jun 2026 04:25:53 +0000
Message-ID: <535887.c4815215298@nixpkgs.nixlore.dev>
In-Reply-To: <535887@nixpkgs.nixlore.dev>
References: <535887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535887#issuecomment-4815215298
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build log cuts off before the actual failure. The crash is in afdko's `otfautohint`, which `cantarell-fonts` runs to hint its variable font (`scripts/make-variable-font.py` → `otfautohint --exclude-glyphs uni0424 build/src/Cantarell-VF.otf`). It exits 1 but only logs an empty `ERROR:`; running it with `--traceback` on the intermediate `Cantarell-VF.otf` reveals an assertion failure:

```
multiprocessing.pool.RemoteTraceback:
"""
Traceback (most recent call last):
  File ".../multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
  File ".../afdko/otfautohint/hinter.py", line 2439, in hint
    return cls.impl._hint(*name)
  File ".../afdko/otfautohint/hinter.py", line 2558, in _hint
    self.hHinter.convertToStemLists()
  File ".../afdko/otfautohint/hinter.py", line 1894, in convertToStemLists
    self.calcInstanceStems(glidx)
  File ".../afdko/otfautohint/hinter.py", line 2010, in calcInstanceStems
    assert lo is not None and hi is not None
AssertionError
"""
```

(afdko 5.0.1, python 3.13.)

This lines up with the afdko-5 theory: `cantarell-fonts` 0.311 declares `afdko>=4.0.3` and its `uv.lock` pins **4.0.3**, but nixpkgs now ships **afdko 5.0.1**. The `calcInstanceStems` assertion is in otfautohint's variable-font instance-stem code, so afdko 5's VF hinting regressed for this font. Pinning the build's afdko back to 4.x (or having cantarell-fonts use it) should restore the build until afdko 5 support lands upstream.
