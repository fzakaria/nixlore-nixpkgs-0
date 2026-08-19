From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl-impersonate: adopt, switch to maintained fork and update 1.5.6 -> 2.1.0
Date: Wed, 19 Aug 2026 20:50:23 +0000
Message-ID: <554045.c5347838194@nixpkgs.nixlore.dev>
In-Reply-To: <554045@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045#issuecomment-5347838194
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 6bab5512fdbbfa36441128f1bf91240a3df5e226 broke `python3Packages.curl-cffi` in `master` as:
```
=================================== FAILURES ===================================
_________________________________ test_verify __________________________________

https_server = <conftest.TestServer object at 0x7ffff1175e50>

    async def test_verify(https_server):
        async with AsyncSession() as s:
>           with pytest.raises(RequestsError, match="SSL certificate problem"):
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           AssertionError: Regex pattern did not match.
E             Expected regex: 'SSL certificate problem'
E             Actual message: "Failed to perform, curl: (60) SSL: no alternative certificate subject name matches target ipv4 address '127.0.0.1'. See https://curl.se/libcurl/c/libcurl-errors.html first for more details."

tests/unittest/test_async_session.py:194: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:     Started server process [385]
INFO:     Uvicorn running on https://127.0.0.1:8001 (Press CTRL+C to quit)
```
