From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: udiskie
Date: Wed, 21 Oct 2026 20:14:41 +0000
Message-ID: <576985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576985
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
$ nix build nixpkgs#udiskie
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350029765

### Relevant log output

```console
cache[device] = password
        self.assertTrue(cache)
    
        del cache[device]
        self.assertFalse(cache)
    
        cache[device] = password
>       self.assertTrue(cache)

test/test_cache.py:107: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
udiskie/cache.py:18: in __bool__
    for key_id in keyutils.list_keys(self.keyring))
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

keyring = -2

    def list_keys(keyring: int = KEY_SPEC_PROCESS_KEYRING) -> [int]:
        """
        List key IDs in the specified keyring.
    
        :param int keyring: keyring ID
        :returns: list of key IDs
        :raises: keyutilsError
        """
        try:
            content = read_key(keyring)
        except KeyNotAvailable:
            return []
>       return array('I', content).tolist()
               ^^^^^^^^^^^^^^^^^^^
E       ValueError: bytes length not a multiple of item size

udiskie/keyutils.py:221: ValueError
=============================== warnings summary ===============================
test/test_cache.py:12
  /build/source/test/test_cache.py:12: PytestCollectionWarning: cannot collect test class 'TestDev' because it has a __init__ constructor (from: test/test_cache.py)
    class TestDev:

test/test_match.py:18
  /build/source/test/test_match.py:18: PytestCollectionWarning: cannot collect test class 'TestDev' because it has a __init__ constructor (from: test/test_match.py)
    class TestDev:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_cache.py::TestPasswordCache::test_is_valid - ValueError: bytes length not a multiple of item size
================== 1 failed, 14 passed, 2 warnings in 17.84s ===================
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.11 (Zokor), 26.11.20260822.2c423e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/d6mryll7gbj6hbczvyrvnflcyxxq11zn-source`


### Notify maintainers

@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576985
