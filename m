From: "panasenco" <panasenco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openstackclient-full
Date: Sat, 03 Jan 2026 00:24:16 +0000
Message-ID: <476432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476432
X-GitHub-Login: panasenco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add `openstackclient-full` to NixOS packages.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
...
Copying tempest.egg-info to build/bdist.linux-x86_64/wheel/./tempest-46.0.0-py3.13.egg-info
...

==============================
Failed 6 tests - output below:
==============================

tempest.tests.lib.common.test_http.TestClosingHttp.test_request
---------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/tempest-46.0.0/tempest/tests/lib/common/test_http.py", line 83, in test_request
    response, data = connection.request(
                     ~~~~~~~~~~~~~~~~~~^
        method=REQUEST_METHOD,
        ^^^^^^^^^^^^^^^^^^^^^^
        url=REQUEST_URL)
        ^^^^^^^^^^^^^^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 138, in request
    return Response(r), r.data
           ~~~~~~~~^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 101, in __init__
    for key, value in info.getheaders().items():
                      ^^^^^^^^^^^^^^^

    AttributeError: 'HTTPResponse' object has no attribute 'getheaders'. Did you mean: 'headers'?


tempest.tests.lib.common.test_http.TestClosingHttp.test_request_with_fields
---------------------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/tempest-46.0.0/tempest/tests/lib/common/test_http.py", line 112, in test_request_with_fields
    connection.request(
    ~~~~~~~~~~~~~~~~~~^
        method=REQUEST_METHOD,
        ^^^^^^^^^^^^^^^^^^^^^^
        url=REQUEST_URL,
        ^^^^^^^^^^^^^^^^
        fields=fields)
        ^^^^^^^^^^^^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 138, in request
    return Response(r), r.data
           ~~~~~~~~^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 101, in __init__
    for key, value in info.getheaders().items():
                      ^^^^^^^^^^^^^^^

    AttributeError: 'HTTPResponse' object has no attribute 'getheaders'. Did you mean: 'headers'?


tempest.tests.lib.common.test_http.TestClosingHttp.test_request_with_headers
----------------------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/tempest-46.0.0/tempest/tests/lib/common/test_http.py", line 135, in test_request_with_headers
    response, _ = connection.request(
                  ~~~~~~~~~~~~~~~~~~^
        method=REQUEST_METHOD,
        ^^^^^^^^^^^^^^^^^^^^^^
        url=REQUEST_URL,
        ^^^^^^^^^^^^^^^^
        headers=headers)
        ^^^^^^^^^^^^^^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 138, in request
    return Response(r), r.data
           ~~~~~~~~^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 101, in __init__
    for key, value in info.getheaders().items():
                      ^^^^^^^^^^^^^^^

    AttributeError: 'HTTPResponse' object has no attribute 'getheaders'. Did you mean: 'headers'?


tempest.tests.lib.common.test_http.TestClosingProxyHttp.test_request
--------------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/tempest-46.0.0/tempest/tests/lib/common/test_http.py", line 83, in test_request
    response, data = connection.request(
                     ~~~~~~~~~~~~~~~~~~^
        method=REQUEST_METHOD,
        ^^^^^^^^^^^^^^^^^^^^^^
        url=REQUEST_URL)
        ^^^^^^^^^^^^^^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 76, in request
    return Response(r), r.data
           ~~~~~~~~^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 41, in __init__
    for key, value in info.getheaders().items():
                      ^^^^^^^^^^^^^^^

    AttributeError: 'HTTPResponse' object has no attribute 'getheaders'. Did you mean: 'headers'?


tempest.tests.lib.common.test_http.TestClosingProxyHttp.test_request_with_fields
--------------------------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/tempest-46.0.0/tempest/tests/lib/common/test_http.py", line 112, in test_request_with_fields
    connection.request(
    ~~~~~~~~~~~~~~~~~~^
        method=REQUEST_METHOD,
        ^^^^^^^^^^^^^^^^^^^^^^
        url=REQUEST_URL,
        ^^^^^^^^^^^^^^^^
        fields=fields)
        ^^^^^^^^^^^^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 76, in request
    return Response(r), r.data
           ~~~~~~~~^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 41, in __init__
    for key, value in info.getheaders().items():
                      ^^^^^^^^^^^^^^^

    AttributeError: 'HTTPResponse' object has no attribute 'getheaders'. Did you mean: 'headers'?


tempest.tests.lib.common.test_http.TestClosingProxyHttp.test_request_with_headers
---------------------------------------------------------------------------------

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/build/tempest-46.0.0/tempest/tests/lib/common/test_http.py", line 135, in test_request_with_headers
    response, _ = connection.request(
                  ~~~~~~~~~~~~~~~~~~^
        method=REQUEST_METHOD,
        ^^^^^^^^^^^^^^^^^^^^^^
        url=REQUEST_URL,
        ^^^^^^^^^^^^^^^^
        headers=headers)
        ^^^^^^^^^^^^^^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 76, in request
    return Response(r), r.data
           ~~~~~~~~^^^

      File "/build/tempest-46.0.0/tempest/lib/common/http.py", line 41, in __init__
    for key, value in info.getheaders().items():
                      ^^^^^^^^^^^^^^^

    AttributeError: 'HTTPResponse' object has no attribute 'getheaders'. Did you mean: 'headers'?



======
Totals
======
Ran: 2465 tests in 199.9282 sec.
 - Passed: 2456
 - Skipped: 3
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 6
Sum of execute time for each test: 256.3261 sec.
```

### Additional context

It looks like an old urllib3 deprecation inside of tempest, which openstackclient-full depends on. Not sure why I'm getting it now.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05pre919991.cad22e7d996a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/ricxl8ir2gagb2ys4lhzgqrkcanvzsj7-nixos/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476432
