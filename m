From: "noahgitsham" <noahgitsham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: udiskie
Date: Thu, 22 Oct 2026 00:03:12 +0000
Message-ID: <576985.c6329321689@nixpkgs.nixlore.dev>
In-Reply-To: <576985@nixpkgs.nixlore.dev>
References: <576985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576985#issuecomment-6329321689
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a different failure from pytest:

Logs
```
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ... ^Mcollected 15 items                                                             

test/test_cache.py ......                                                [ 40%]
test/test_keyutils.py ..F....                                            [ 86%]
test/test_match.py ..                                                    [100%]

=================================== FAILURES ===================================
_________________________ TestKeyutils.test_invalidate _________________________

self = <test_keyutils.TestKeyutils testMethod=test_invalidate>

    def test_invalidate(self):
        """A key can be deleted manually."""
        key = b'GAMMA'
        val = '{<}hëllo ωορλδ!{>}'.encode('utf-8')
        key_id = keyutils.add_key(key, val)
        self.assertEqual(keyutils.request_key(key), key_id)
        self.assertEqual(keyutils.read_key(key_id), val)
    
        keyutils.invalidate(key_id)
        with self.assertRaises(keyutils.KeyutilsError):
            keyutils.read_key(key_id)
        with self.assertRaises(keyutils.KeyNotAvailable):
>           keyutils.request_key(key)

test/test_keyutils.py:64: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
udiskie/keyutils.py:175: in request_key
    return _errcheck(_request_key(b"user", key, c_char_p(), keyring))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _errcheck(result):
        if result < 0:
            err_code = ctypes.get_errno()
            exc_type = _errno_map.get(err_code, KeyutilsError)
>           raise exc_type(err_code)
E           udiskie.keyutils.KeyRevoked: [Errno 128] EKEYREVOKED: 'Key has been revoked'

udiskie/keyutils.py:67: KeyRevoked
=============================== warnings summary ===============================
test/test_cache.py:12
  /build/source/test/test_cache.py:12: PytestCollectionWarning: cannot collect test class 'TestDev' because it has a __init__ constructor (from: test/test_cache.py)
    class TestDev:

test/test_match.py:18
  /build/source/test/test_match.py:18: PytestCollectionWarning: cannot collect test class 'TestDev' because it has a __init__ constructor (from: test/test_match.py)
    class TestDev:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_keyutils.py::TestKeyutils::test_invalidate - udiskie.keyutils.KeyRevoked: [Errno 128] EKEYREVOKED: 'Key has been revoked'
================== 1 failed, 14 passed, 2 warnings in 19.47s ===================
```
