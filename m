From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:17:36 +0000
Message-ID: <504804.c5108652874@nixpkgs.nixlore.dev>
In-Reply-To: <504804@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#issuecomment-5108652874
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @dotlambda — all 18 threads addressed. Rebased onto current master and squashed into four clean per-package commits.

**Structural changes**

- All four packages converted to the `finalAttrs` form; the `let version = ...; in` wrappers are gone, and the changelogs use `finalAttrs.src.tag` as suggested. All four changelog URLs verified to return 200.
- `maintainers = [ lib.maintainers.imalison ];` added to all four.
- Descriptions cleaned up per the meta guidelines (no trailing periods, not full sentences).

**lute3: no more `overrideAttrs`, and no more mecab**

Rather than convert the `python3.override` block to `overrideScope`, I removed it. Neither pin was actually load-bearing — lute3 only calls `PlatformDirs()` and `waitress.serve()`, both unchanged across those majors — so it's now `pythonRelaxDeps = [ "platformdirs" "waitress" ]` against platformdirs 4.10.0 and waitress 3.0.2. This also means no `platformdirs_3`/`waitress_2` packages are needed (neither exists in master; the PR linked in that thread, #421201, is actually the *discourage overrideAttrs* README change).

With natto-py patched to find mecab itself, lute3 no longer references mecab at all — `propagatedBuildInputs`, the `makeWrapperArgs` PATH prefix, the `japaneseSupport` flag and the `MECAB_PATH` export are all gone.

`disabledTestPaths` is also gone: those two files were just `pytest-bdd` step definitions and `pytest-bdd` wasn't in `nativeCheckInputs`. Added it and enabled the tests — **502 passed**.

**natto-py: mecab hardcoded via patch**
```nix
postPatch = ''
  substituteInPlace natto/environment.py \
    --replace-fail "['mecab', '-D']" "['${lib.getExe' mecab "mecab"}', '-D']" \
    --replace-fail "['mecab-config', '--libs-only-L']" "['${lib.getExe' mecab "mecab-config"}', '--libs-only-L']"
'';
```
Verified in a completely empty environment (`env -i`, no PATH):
```
charset = utf8
libpath = /nix/store/...-mecab-0.996/lib/libmecab.so
  日本語 名詞   の 助詞   形態素 名詞   解析 名詞
```
and through lute3's own parser: `japanese supported = True`.

**One thread left open**

The only suggestion I didn't apply is removing `mecab` from natto-py's `nativeCheckInputs`. The upstream *test suite* shells out to a bare `mecab`/`mecab-config` in five places the library patch doesn't cover, and `tests/__init__.py` refuses to run without `MECAB_PATH`/`MECAB_CHARSET`. Details in that thread — happy to patch the test files too if you'd prefer that over a check-only input.

**Also picked up from the master rebase:** subtitle-parser caps `chardet<6` and master is now on chardet 6.0.0, so that bound is relaxed too (only `chardet.UniversalDetector` is used).

**Builds:** `natto-py` (90 tests), `openepub`, `subtitle-parser`, `lute3` (502 tests) all green on x86_64-linux.
