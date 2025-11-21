From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.2.1 -> 8.3.1
Date: Fri, 21 Nov 2025 17:39:27 +0000
Message-ID: <454434.c3564024069@nixpkgs.nixlore.dev>
In-Reply-To: <454434@nixpkgs.nixlore.dev>
References: <454434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454434#issuecomment-3564024069
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this broke mkdocs:
```
======================================================================
FAIL: test_serve_default (tests.cli_tests.CLITests.test_serve_default)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/mock.py", line 1426, in patched
    return func(*newargs, **newkeywargs)
  File "/build/source/mkdocs/tests/cli_tests.py", line 22, in test_serve_default
    mock_serve.assert_called_once_with(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        dev_addr=None,
        ^^^^^^^^^^^^^^
    ...<8 lines>...
        watch=(),
        ^^^^^^^^^
    )
    ^
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/mock.py", line 244, in assert_called_once_with
    return mock.assert_called_once_with(*args, **kwargs)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/mock.py", line 991, in assert_called_once_with
    return self.assert_called_with(*args, **kwargs)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/mock.py", line 979, in assert_called_with
    raise AssertionError(_error_message()) from cause
AssertionError: expected call not found.
Expected: serve(dev_addr=None, open_in_browser=False, livereload=True, build_type=None, config_file=None, strict=None, theme=None, use_directory_urls=None, watch_theme=False, watch=())
  Actual: serve(dev_addr=None, open_in_browser=False, livereload=False, build_type=None, watch_theme=False, watch=(), config_file=None, strict=None, theme=None, use_directory_urls=None)
```
Maybe https://github.com/mkdocs/mkdocs/issues/4032 is related?
Note that https://github.com/pallets/click/pull/3152 does *not* fix this.
cc @rkoe
