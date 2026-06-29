From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendar-cli: fix build on darwin
Date: Mon, 29 Jun 2026 22:54:20 +0000
Message-ID: <497560.c4838010879@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560#issuecomment-4838010879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused why `writableTmpDirAsHomeHook` isn't working as expected:
```
============================= test session starts ==============================
platform darwin -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-93909-3010630629/source
configfile: pyproject.toml
plugins: pyfakefs-6.0.0, asyncio-1.3.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 870 items                                                            

tests/test_async_davclient.py .........ss............................... [  4%]
......................                                                   [  7%]
tests/test_async_integration.py ........s.........................ss..s. [ 11%]
.s.....s....ss...............s.........................ss..s..s.....s... [ 20%]
.ss.......                                                               [ 21%]
tests/test_caldav.py .....F...s..s.ssss.....s...s..................ss... [ 27%]
...................s.ssss.....s...s..................ss................. [ 35%]
.....                                                                    [ 36%]
tests/test_caldav_unit.py .............................................. [ 41%]
........................................................................ [ 49%]
........                                                                 [ 50%]
tests/test_cdav.py ........                                              [ 51%]
tests/test_compatibility_hints.py .....................................  [ 55%]
tests/test_docs.py ...                                                   [ 56%]
tests/test_examples.py .....                                             [ 56%]
tests/test_jmap_integration.py ssssssssssssssssssssssss                  [ 59%]
tests/test_jmap_unit.py ................................................ [ 64%]
........................................................................ [ 73%]
........................................................................ [ 81%]
....................................................                     [ 87%]
tests/test_lazy_import.py ..............                                 [ 89%]
tests/test_protocol.py ..............                                    [ 90%]
tests/test_schedule_tag.py ........                                      [ 91%]
tests/test_search.py .............................                       [ 94%]
tests/test_search_collation.py .................                         [ 96%]
tests/test_servers/test_config_loader.py .........                       [ 97%]
tests/test_substring_workaround.py ......                                [ 98%]
tests/test_sync_token_fallback.py .......X                               [ 99%]
tests/test_utils.py .                                                    [ 99%]
tests/test_vcal.py ...                                                   [100%]

=================================== FAILURES ===================================
____________ test_get_davclient_returns_none_without_env_or_config _____________

fs = <pyfakefs.fake_filesystem.FakeFilesystem object at 0x105c907d0>

    def test_get_davclient_returns_none_without_env_or_config(fs) -> None:
        """get_davclient() must return None when PYTHON_CALDAV_USE_TEST_SERVER is not set
        and no config file is present."""
        from unittest.mock import patch
    
        with patch.dict(os.environ, {}, clear=True):
>           result = get_davclient()
                     ^^^^^^^^^^^^^^^

/nix/var/nix/builds/nix-93909-3010630629/source/tests/test_caldav.py:578: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/var/nix/builds/nix-93909-3010630629/source/caldav/davclient.py:970: in get_davclient
    return _base_get_davclient(DAVClient, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/var/nix/builds/nix-93909-3010630629/source/caldav/base_client.py:903: in get_davclient
    conn_params = config.get_connection_params(
/nix/var/nix/builds/nix-93909-3010630629/source/caldav/config.py:300: in get_connection_params
    conn_params = _get_file_config(config_file, config_section)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/var/nix/builds/nix-93909-3010630629/source/caldav/config.py:328: in _get_file_config
    cfg = read_config(file_path)
          ^^^^^^^^^^^^^^^^^^^^^^
/nix/var/nix/builds/nix-93909-3010630629/source/caldav/config.py:88: in read_config
    cfg = read_config(config_file)
          ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/var/nix/builds/nix-93909-3010630629/source/caldav/config.py:96: in read_config
    with open(fn, "rb") as config_file:
         ^^^^^^^^^^^^^^
/nix/store/3zpv6ip320fncq9mlf3ygab81hqwqxg6-python3.13-pyfakefs-6.0.0/lib/python3.13/site-packages/pyfakefs/fake_io.py:90: in open
    return fake_open(
/nix/store/3zpv6ip320fncq9mlf3ygab81hqwqxg6-python3.13-pyfakefs-6.0.0/lib/python3.13/site-packages/pyfakefs/fake_open.py:105: in fake_open
    return fake_file_open(
/nix/store/3zpv6ip320fncq9mlf3ygab81hqwqxg6-python3.13-pyfakefs-6.0.0/lib/python3.13/site-packages/pyfakefs/fake_open.py:136: in __call__
    return self.call(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3zpv6ip320fncq9mlf3ygab81hqwqxg6-python3.13-pyfakefs-6.0.0/lib/python3.13/site-packages/pyfakefs/fake_open.py:256: in call
    self.filesystem.raise_os_error(errno.EISDIR, file_path)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <pyfakefs.fake_filesystem.FakeFilesystem object at 0x105c907d0>
err_no = 21, filename = '//.config//caldav/calendar.conf', winerror = None

    def raise_os_error(
        self,
        err_no: int,
        filename: AnyString | None = None,
        winerror: int | None = None,
    ) -> NoReturn:
        """Raises OSError.
        The error message is constructed from the given error code and shall
        start with the error string issued in the real system.
        Note: this is not true under Windows if winerror is given - in this
        case a localized message specific to winerror will be shown in the
        real file system.
    
        Args:
            err_no: A numeric error code from the C variable errno.
            filename: The name of the affected file, if any.
            winerror: Windows only - the specific Windows error code.
        """
        message = os.strerror(err_no)
        if winerror is not None and sys.platform == "win32" and self.is_windows_fs:
            raise OSError(err_no, message, filename, winerror)
>       raise OSError(err_no, message, filename)
E       IsADirectoryError: [Errno 21] Is a directory: '//.config//caldav/calendar.conf'

/nix/store/3zpv6ip320fncq9mlf3ygab81hqwqxg6-python3.13-pyfakefs-6.0.0/lib/python3.13/site-packages/pyfakefs/fake_filesystem.py:494: IsADirectoryError
=========================== short test summary info ============================
FAILED tests/test_caldav.py::test_get_davclient_returns_none_without_env_or_config - IsADirectoryError: [Errno 21] Is a directory: '//.config//caldav/calendar.c...
======= 1 failed, 807 passed, 61 skipped, 1 xpassed in 900.26s (0:15:00) =======
```
Feel free to add a commit to this PR if you know a solution.
