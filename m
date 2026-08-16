From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-health-check: 4.4.4 -> 4.5.0
Date: Sun, 16 Aug 2026 14:24:41 +0000
Message-ID: <553101.r4946392366@nixpkgs.nixlore.dev>
In-Reply-To: <553101@nixpkgs.nixlore.dev>
References: <553101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553101#pullrequestreview-4946392366
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get two failing tests when I try to build this locally:
```
tests/test_checks.py ......                                              [  2%]
tests/test_management.py .............                                   [  9%]
tests/contrib/test_psutil.py FF............................              [ 24%]
tests/test_base.py .......                                               [ 27%]
tests/test_checks.py ........ss.s....................                    [ 43%]
tests/test_exceptions.py ........................                        [ 55%]
tests/test_management.py ...                                             [ 56%]
tests/test_views.py .................................................... [ 82%]
ssssssssssss.......................                                      [100%]

=================================== FAILURES ===================================
___________________ TestDisk.test_run_check__disk_accessible ___________________

self = <tests.contrib.test_psutil.TestDisk object at 0x7ffff473d450>

    @pytest.mark.asyncio
    async def test_run_check__disk_accessible(self):
        """Disk space check completes successfully."""
        check = Disk()
        result = await check.get_result()
>       assert result.error is None
E       AssertionError: assert ServiceWarning('93.9\u202f% disk usage') is None
E        +  where ServiceWarning('93.9\u202f% disk usage') = HealthCheckResult(check=Disk(path='/build/source', hostname='loca>

tests/contrib/test_psutil.py:30: AssertionError
_____________________ TestDisk.test_run_check__custom_path _____________________

self = <tests.contrib.test_psutil.TestDisk object at 0x7ffff46b4410>

    @pytest.mark.asyncio
    async def test_run_check__custom_path(self):
        """Disk check succeeds with custom path."""
        with tempfile.TemporaryDirectory() as tmpdir:
            check = Disk(path=tmpdir)
            result = await check.get_result()
>           assert result.error is None
E           AssertionError: assert ServiceWarning('93.9\u202f% disk usage') is None
E            +  where ServiceWarning('93.9\u202f% disk usage') = HealthCheckResult(check=Disk(path='/build/tmpnzxpqiq4', hostn>

tests/contrib/test_psutil.py:38: AssertionError
=========================== short test summary info ============================
FAILED tests/contrib/test_psutil.py::TestDisk::test_run_check__disk_accessible - AssertionError: assert ServiceWarning('93.9\u>
FAILED tests/contrib/test_psutil.py::TestDisk::test_run_check__custom_path - AssertionError: assert ServiceWarning('93.9\u202f>
=========== 2 failed, 185 passed, 27 skipped, 3 deselected in 6.95s ============
```
I'm not sure why the update bot didn't catch this, but unless it's some weird issue with my nix setup I don't think this should be merged.
