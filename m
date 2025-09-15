From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2025.04.21.00 -> 2025.09.15.00
Date: Mon, 15 Sep 2025 13:31:57 +0000
Message-ID: <442473.c3292186562@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473#issuecomment-3292186562
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fb packages are fine, but the CI fail is in the py-xdist package:
```
________________ TestLoadScope.test_workqueue_ordered_by_input _________________
[gw1] darwin -- Python 3.13.7 /nix/store/bxacgyjm7zv7r1xsd0b9psyrl4iv8k80-python3-3.13.7/bin/python3.13

self = <acceptance_test.TestLoadScope object at 0x105881350>
pytester = <Pytester PosixPath('/nix/var/nix/builds/nix-build-python3.13-pytest-xdist-3.8.0.drv-2240-4256985083/pytest-of-_nixbld1/pytest-0/popen-gw1/test_workqueue_ordered_by_i
nput0')>

    def test_workqueue_ordered_by_input(self, pytester: pytest.Pytester) -> None:
        test_file = """
            import pytest
            @pytest.mark.parametrize('i', range({}))
            def test(i):
                pass
        """
        pytester.makepyfile(test_a=test_file.format(10), test_b=test_file.format(20))
        result = pytester.runpytest(
            "-n2", "--dist=loadscope", "--no-loadscope-reorder", "-v"
        )
>       assert get_workers_and_test_count_by_prefix(
            "test_a.py::test", result.outlines
        ) == {"gw0": 10}
E       AssertionError: assert {'gw1': 10} == {'gw0': 10}
E
E         Left contains 1 more item:
E         {'gw1': 10}
E         Right contains 1 more item:
E         {'gw0': 10}
E         Use -v to get more diff

/nix/var/nix/builds/nix-build-python3.13-pytest-xdist-3.8.0.drv-2240-4256985083/pytest_xdist-3.8.0/testing/acceptance_test.py:1268: AssertionError
....
....
FAILED testing/acceptance_test.py::TestLoadScope::test_workqueue_ordered_by_input - AssertionError: assert {'gw1': 10} == {'gw0': 10}
============ 1 failed, 185 passed, 6 skipped, 10 xfailed in 26.76s =============
```
