From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cpython: 3.13.12 -> 3.13.13; 3.14.3 -> 3.14.4; 3.15.0a7 -> 3.15.0a8
Date: Thu, 09 Apr 2026 10:17:50 +0000
Message-ID: <508075.r4081476000@nixpkgs.nixlore.dev>
In-Reply-To: <508075@nixpkgs.nixlore.dev>
References: <508075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508075#pullrequestreview-4081476000
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python31{3,4,5}` build on `x86_64-linux`
- Verified basic functionality of the REPLs of all of the above interpreters on `x86_64-linux`

A screenshot of the new 3.15 fancycompleter:

https://github.com/user-attachments/assets/d361b5eb-b777-4dac-901d-3e23d8296dff

tkinter is failing transitively due to a mypy test failing:
```
=================================== FAILURES ===================================
___________________ testAllBase64Features_librt_experimental ___________________
[gw9] linux -- Python 3.13.13 /nix/store/xdj4p7g382ynxgimglm09ghh0p5m9mn4-python3-3.13.13/bin/python3.13
data: /build/source/mypyc/test-data/run-base64.test:1:
Failed: Invalid output (/build/source/mypyc/test-data/run-base64.test, line 1)
----------------------------- Captured stdout call -----------------------------

*** Exit status: 1
----------------------------- Captured stderr call -----------------------------

Generated files: /build/source/.mypyc_test_output (for first failure only)

Expected:
Actual:
  << test_decode_with_extra_data_after_padding >> (diff)
  Traceback (most recent call last): (diff)
    File "driver.py", line 57, in <module> (diff)
      raise failures[-1][1][1] (diff)
    File "driver.py", line 28, in <module> (diff)
      test_func() (diff)
      ~~~~~~~~~^^ (diff)
    File "run-base64.test", line 139, in test_decode_with_extra_data_after_padding (diff)
      check_decode(b"eA==x", encoded=True) (diff)
    File "run-base64.test", line 63, in check_decode (diff)
      assert b64decode(enc) == getattr(base64, "b64decode")(enc) (diff)
    File "/nix/store/xdj4p7g382ynxgimglm09ghh0p5m9mn4-python3-3.13.13/lib/python3.13/base64.py", line 88, in b64decode (diff)
      return binascii.a2b_base64(s, strict_mode=validate) (diff)
             ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^ (diff)
  binascii.Error: Incorrect padding (diff)

Update the test output using --update-data (implies -n0; you can additionally use the -k selector to update only specific tests)
------------------------------ Captured log call -------------------------------
[...]
=========================== short test summary info ============================
FAILED mypyc/test/test_run.py::TestRun::run-base64.test::testAllBase64Features_librt_experimental - data: /build/source/mypyc/test-data/run-base64.test:1:
===== 1 failed, 12820 passed, 362 skipped, 13 xfailed in 95.63s (0:01:35) ======
```
Looks like https://github.com/python/mypy/issues/21120, upstream is [skipping parts of this test](https://github.com/python/mypy/pull/21193) for now. But nothing we couldn't fix on staging, as done in the past for similar failures (see e.g. https://github.com/NixOS/nixpkgs/pull/486806). I'll propose a fix later today when I have more time if this doesn't get picked up by then.

Reviewed-by: thunze <thunze@users.noreply.github.com>
