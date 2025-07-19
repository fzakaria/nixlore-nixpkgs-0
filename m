From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scrapy: 2.12.0 -> 2.13.3
Date: Sat, 19 Jul 2025 03:08:02 +0000
Message-ID: <426009.c3091451631@nixpkgs.nixlore.dev>
In-Reply-To: <426009@nixpkgs.nixlore.dev>
References: <426009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426009#issuecomment-3091451631
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426009`
Commit: `add1c1e29e89fece4f7fb9f46edeb3f78d36567e`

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
    def get_reactor_settings() -> dict[str, Any]:
        """Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``"TWISTED_REACTOR"`` setting value when creating it.
        """
        if not is_reactor_installed():
>           raise RuntimeError(
                "get_reactor_settings() called without an installed reactor,"
                " you may need to install a reactor explicitly when running your tests."
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/ya21syz868dvklzi1h5apvrn1vq3qg16-python3.12-scrapy-2.13.3/lib/python3.12/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.09s ========================</pre>

python312Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to "scrapy_splash.SplashRequestFingerprinter" instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?y=2&x=1>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#id2>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2>)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 2.81s ============</pre>

python313Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -> dict[str, Any]:
        """Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``"TWISTED_REACTOR"`` setting value when creating it.
        """
        if not is_reactor_installed():
>           raise RuntimeError(
                "get_reactor_settings() called without an installed reactor,"
                " you may need to install a reactor explicitly when running your tests."
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/14wlclkrb4as2zriw534kzsqxbmk1xky-python3.13-scrapy-2.13.3/lib/python3.13/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.11s ========================</pre>

python313Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to "scrapy_splash.SplashRequestFingerprinter" instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?y=2&x=1>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#id2>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert '6a083564cccad702c3d16e75076a8ce55202d824' != '6a083564cccad702c3d16e75076a8ce55202d824'
 +  where '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2#!id2>)
 +  and   '6a083564cccad702c3d16e75076a8ce55202d824' = splash_request_fingerprint(<GET http://example.com/foo?x=1&y=2>)
=========== 4 failed, 52 passed, 12 skipped, 1009 warnings in 2.49s ============</pre>
