From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scrapy: 2.13.3 -> 2.13.4
Date: Sun, 23 Nov 2025 14:26:29 +0000
Message-ID: <462852.c3568014433@nixpkgs.nixlore.dev>
In-Reply-To: <462852@nixpkgs.nixlore.dev>
References: <462852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462852#issuecomment-3568014433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462852`
Commit: [`614abdb47b8d334b900f269bd452a30c53faf112`](https://github.com/NixOS/nixpkgs/commit/614abdb47b8d334b900f269bd452a30c53faf112) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/614abdb47b8d334b900f269bd452a30c53faf112..pull/462852/head))
Merge: [`cb83710500a5dc78f52b108f867822830f798e6a`](https://github.com/NixOS/nixpkgs/commit/cb83710500a5dc78f52b108f867822830f798e6a)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19612331860

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-fake-useragent.dist
- python313Packages.scrapy-splash
- python313Packages.scrapy-splash.dist

  :white_check_mark: 6 packages built:

- cewler
- cewler.dist
- python312Packages.scrapy
- python312Packages.scrapy.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist

---

Error logs: `x86_64-linux`

python312Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/ag1pgmsnb9sfm66l029q7lpsnis7iz64-python3.12-scrapy-2.13.4/lib/python3.12/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.15s ========================</pre>

python312Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 4.75s ============</pre>

python313Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/0y0p2v05qra8rn87qzs9b96c7szjrbi1-python3.13-scrapy-2.13.4/lib/python3.13/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.26s ========================</pre>

python313Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 5.11s ============</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-fake-useragent.dist
- python313Packages.scrapy-splash
- python313Packages.scrapy-splash.dist

  :white_check_mark: 6 packages built:

- cewler
- cewler.dist
- python312Packages.scrapy
- python312Packages.scrapy.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist

---

Error logs: `aarch64-linux`

python312Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/ff7g0qpi0gi4mgcfnra7di31qbzb0la7-python3.12-scrapy-2.13.4/lib/python3.12/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.13s ========================</pre>

python312Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 4.31s ============</pre>

python313Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/arahlp3a5n00x5xsqa5srhfmg1ksdi1n-python3.13-scrapy-2.13.4/lib/python3.13/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.13s ========================</pre>

python313Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 3.85s ============</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 8 packages failed to build:

- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-fake-useragent.dist
- python313Packages.scrapy-splash
- python313Packages.scrapy-splash.dist

  :white_check_mark: 6 packages built:

- cewler
- cewler.dist
- python312Packages.scrapy
- python312Packages.scrapy.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist

---

Error logs: `x86_64-darwin`

python312Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/fv6g878blqrixwcc8i14b50hjz825bax-python3.12-scrapy-2.13.4/lib/python3.12/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.26s ========================</pre>

python312Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /nix/build/nix-11903-2366870723/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 13.19s ===========</pre>

python313Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/mvb81115rfzykzm7f70ng33flbpwzzw0-python3.13-scrapy-2.13.4/lib/python3.13/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.25s ========================</pre>

python313Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /nix/build/nix-11903-2366870726/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 5.03s ============</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 8 packages failed to build:

- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-fake-useragent.dist
- python313Packages.scrapy-splash
- python313Packages.scrapy-splash.dist

  :white_check_mark: 6 packages built:

- cewler
- cewler.dist
- python312Packages.scrapy
- python312Packages.scrapy.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist

---

Error logs: `aarch64-darwin`

python312Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/c00wlk9kfkxjzdx52mz970h37d1sbdlm-python3.12-scrapy-2.13.4/lib/python3.12/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.38s ========================</pre>

python312Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /nix/build/nix-5417-110827304/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 5.97s ============</pre>

python313Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/0zkfjf12wxcw6hbvvv1iwdmm172l2w8f-python3.13-scrapy-2.13.4/lib/python3.13/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.24s ========================</pre>

python313Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /nix/build/nix-5417-110827307/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 3.79s ============</pre>
