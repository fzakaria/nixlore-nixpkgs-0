From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Thu, 17 Jul 2025 11:52:14 +0000
Message-ID: <425929.rc2213133222@nixpkgs.nixlore.dev>
In-Reply-To: <425929.rc2211801593@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev> <425929.rc2211801593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#discussion_r2213133222
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -17,26 +17,60 @@
> [...]
> +  ];
>  
>    disabledTests = [
>      # test fails with filename normalization on zfs
>      "test_file_surrogates"
> +    # for some reason the tests fail to execute cat, even though they run with less just fine,
> +    # even adding coreutils to nativeCheckInputs explicitly does not change anything
> +    "test_echo_via_pager[test0-cat]"

You mean the upstream test code? I also am puzzled on why this doesn't work. I tried to manually run `cat` in the `checkPhase` and of course everything just worked there.

```
E       AssertionError: Unexpected pager output in test case 'Writing to stderr during generator execution'
E       assert '' == 'testtest\n'
E
E         - testtest
```

```
=========================== short test summary info ============================
FAILED tests/test_utils.py::test_echo_via_pager[test0-cat] - AssertionError: Unexpected pager output in test case 'Plain string argument'
FAILED tests/test_utils.py::test_echo_via_pager[test0-cat ] - AssertionError: Unexpected pager output in test case 'Plain string argument'
FAILED tests/test_utils.py::test_echo_via_pager[test0- cat ] - AssertionError: Unexpected pager output in test case 'Plain string argument'
FAILED tests/test_utils.py::test_echo_via_pager[test1-cat] - AssertionError: Unexpected pager output in test case 'Iterable argument'
FAILED tests/test_utils.py::test_echo_via_pager[test1-cat ] - AssertionError: Unexpected pager output in test case 'Iterable argument'
FAILED tests/test_utils.py::test_echo_via_pager[test1- cat ] - AssertionError: Unexpected pager output in test case 'Iterable argument'
FAILED tests/test_utils.py::test_echo_via_pager[test2-cat] - AssertionError: Unexpected pager output in test case 'Generator function ar...
FAILED tests/test_utils.py::test_echo_via_pager[test2-cat ] - AssertionError: Unexpected pager output in test case 'Generator function ar...
FAILED tests/test_utils.py::test_echo_via_pager[test2- cat ] - AssertionError: Unexpected pager output in test case 'Generator function ar...
FAILED tests/test_utils.py::test_echo_via_pager[test3-cat] - AssertionError: Unexpected pager output in test case 'String generator argu...
FAILED tests/test_utils.py::test_echo_via_pager[test3-cat ] - AssertionError: Unexpected pager output in test case 'String generator argu...
FAILED tests/test_utils.py::test_echo_via_pager[test3- cat ] - AssertionError: Unexpected pager output in test case 'String generator argu...
FAILED tests/test_utils.py::test_echo_via_pager[test4-cat] - AssertionError: Unexpected pager output in test case 'Number generator expr...
FAILED tests/test_utils.py::test_echo_via_pager[test4-cat ] - AssertionError: Unexpected pager output in test case 'Number generator expr...
FAILED tests/test_utils.py::test_echo_via_pager[test4- cat ] - AssertionError: Unexpected pager output in test case 'Number generator expr...
FAILED tests/test_utils.py::test_echo_via_pager[test7-cat] - AssertionError: Unexpected pager output in test case 'Keyboard interrupt sh...
FAILED tests/test_utils.py::test_echo_via_pager[test7-cat ] - AssertionError: Unexpected pager output in test case 'Keyboard interrupt sh...
FAILED tests/test_utils.py::test_echo_via_pager[test7- cat ] - AssertionError: Unexpected pager output in test case 'Keyboard interrupt sh...
FAILED tests/test_utils.py::test_echo_via_pager[test8-cat] - AssertionError: Unexpected pager output in test case 'Writing to stdout dur...
FAILED tests/test_utils.py::test_echo_via_pager[test8-cat ] - AssertionError: Unexpected pager output in test case 'Writing to stdout dur...
FAILED tests/test_utils.py::test_echo_via_pager[test8- cat ] - AssertionError: Unexpected pager output in test case 'Writing to stdout dur...
FAILED tests/test_utils.py::test_echo_via_pager[test9-cat] - AssertionError: Unexpected pager output in test case 'Writing to stderr dur...
FAILED tests/test_utils.py::test_echo_via_pager[test9-cat ] - AssertionError: Unexpected pager output in test case 'Writing to stderr dur...
FAILED tests/test_utils.py::test_echo_via_pager[test9- cat ] - AssertionError: Unexpected pager output in test case 'Writing to stderr dur...
===== 24 failed, 713 passed, 21 skipped, 2 deselected, 1 xfailed in 1.48s =====
```
