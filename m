From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valkey: 8.1.4 -> 9.0.1
Date: Tue, 11 Nov 2025 15:12:50 +0000
Message-ID: <457386.c3517377132@nixpkgs.nixlore.dev>
In-Reply-To: <457386@nixpkgs.nixlore.dev>
References: <457386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457386#issuecomment-3517377132
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python312Packages.valkey keeps failing with
```
=================================== FAILURES ===================================
_______________________ test_valkey_from_pool[from_url] ________________________

request = <FixtureRequest for <Function test_valkey_from_pool[from_url]>>
from_url = True

    @pytest.mark.parametrize("from_url", (True, False), ids=("from_url", "from_args"))
    def test_valkey_from_pool(request, from_url):
        """Verify that basic Valkey instances created using `from_pool()`
        have auto_close_connection_pool set to True"""
    
        url: str = request.config.getoption("--valkey-url")
        url_args = parse_url(url)
    
        pool = None
    
        def get_valkey_connection():
            nonlocal pool
            if from_url:
                pool = ConnectionPool.from_url(url)
            else:
                pool = ConnectionPool(**url_args)
            return Valkey.from_pool(pool)
    
        called = 0
    
        def mock_disconnect(_):
            nonlocal called
            called += 1
    
        with patch.object(ConnectionPool, "disconnect", mock_disconnect):
            with get_valkey_connection() as r1:
                assert r1.auto_close_connection_pool is True
    
>       assert called == 1
E       assert 2 == 1

tests/test_connection.py:297: AssertionError
=========================== short test summary info ============================
FAILED tests/test_connection.py::test_valkey_from_pool[from_url] - assert 2 == 1
= 1 failed, 1962 passed, 485 skipped, 615 deselected, 1 xfailed, 22 xpassed in 91.64s (0:01:31) =
```
for me, unlike python313Packages.valkey. Can you reproduce?
