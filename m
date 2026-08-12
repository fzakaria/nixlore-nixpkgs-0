From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.28.1 -> 0.28.2
Date: Wed, 12 Aug 2026 15:37:28 +0000
Message-ID: <551779.c5268994287@nixpkgs.nixlore.dev>
In-Reply-To: <551779@nixpkgs.nixlore.dev>
References: <551779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551779#issuecomment-5268994287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the next flaky test ....
```
wandb> ________ test_table_logging_mode_incremental_warns_after_100_increments ________
wandb> [gw4] linux -- Python 3.14.6 /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14
wandb>
wandb> mocker = <pytest_mock.plugin.MockerFixture object at 0x7ffe14e1b8a0>
wandb> mock_run = <function mock_run.<locals>.mock_run_fn at 0x7ffe13ee4250>
wandb> mock_wandb_log = <tests.fixtures.mock_wandb_log.MockWandbLog object at 0x7ffe14cdbd90>
wandb>
wandb>     def test_table_logging_mode_incremental_warns_after_100_increments(
wandb>         mocker, mock_run, mock_wandb_log
wandb>     ):
wandb>         """Test that INCREMENTAL mode warns when exceeding 100 increments."""
wandb>         run = mock_run()
wandb>         mocker.patch.object(run, "log_artifact")
wandb>         t = wandb.Table(columns=["a"], data=[[0]], log_mode="INCREMENTAL")
wandb>
wandb>         run.log({"table": t})
wandb>         for i in range(1, 101):
wandb>             t.add_data(i)
wandb>             if i < 100:
wandb> >               run.log({"table": t})
wandb>
wandb> /build/source/tests/unit_tests/test_tables.py:441:
wandb> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wandb> /build/source/wandb/sdk/wandb_run.py:328: in wrapper
wandb>     return func(self, *args, **kwargs)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/wandb_run.py:386: in wrapper_fn
wandb>     return func(self, *args, **kwargs)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/wandb_run.py:373: in wrapper
wandb>     return func(self, *args, **kwargs)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/wandb_run.py:2012: in log
wandb>     self._log(data=data, step=step, commit=commit)
wandb> /build/source/wandb/sdk/wandb_run.py:1723: in _log
wandb>     self._partial_history_callback(data, step, commit)
wandb> /build/source/wandb/sdk/wandb_run.py:328: in wrapper
wandb>     return func(self, *args, **kwargs)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/wandb_run.py:1554: in _partial_history_callback
wandb>     self._interface.publish_partial_history(
wandb> /build/source/wandb/sdk/interface/interface.py:694: in publish_partial_history
wandb>     data = history_dict_to_json(run, data, step=user_step, ignore_copy_err=True)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/data_types/utils.py:57: in history_dict_to_json
wandb>     payload[key] = val_to_json(
wandb> /build/source/wandb/sdk/data_types/utils.py:156: in val_to_json
wandb>     _log_table_artifact(val, key, run)
wandb> /build/source/wandb/sdk/data_types/utils.py:206: in _log_table_artifact
wandb>     art.add(val, entry_name)
wandb> /build/source/wandb/sdk/artifacts/_validators.py:295: in wrapper
wandb>     return method(self, *args, **kwargs)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/artifacts/artifact.py:1751: in add
wandb>     entry = self.add_file(file_path, name, is_tmp_name)
wandb>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/artifacts/_validators.py:295: in wrapper
wandb>     return method(self, *args, **kwargs)
wandb>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> /build/source/wandb/sdk/artifacts/artifact.py:1500: in add_file
wandb>     return self._add_local_file(
wandb> /build/source/wandb/sdk/artifacts/artifact.py:1781: in _add_local_file
wandb>     shutil.copyfile(path, staging_path)
wandb> /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/shutil.py:328: in copyfile
wandb>     _fastcopy_copy_file_range(fsrc, fdst)
wandb> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wandb>
wandb> fsrc = <_io.BufferedReader name='/build/tmpncv5xnt6/42-1786548745180.table.table.json'>
wandb> fdst = <_io.BufferedWriter name='/build/.home/.local/share/wandb/artifacts/staging/tmp1hamzkqg'>
wandb>
wandb>     def _fastcopy_copy_file_range(fsrc, fdst):
wandb>         """Copy data from one regular mmap-like fd to another by using
wandb>         a high-performance copy_file_range(2) syscall that gives filesystems
wandb>         an opportunity to implement the use of reflinks or server-side copy.
wandb>
wandb>         This should work on Linux >= 4.5 only.
wandb>         """
wandb>         try:
wandb>             infd = fsrc.fileno()
wandb>             outfd = fdst.fileno()
wandb>         except Exception as err:
wandb>             raise _GiveupOnFastCopy(err)  # not a regular file
wandb>
wandb>         blocksize = _determine_linux_fastcopy_blocksize(infd)
wandb>         offset = 0
wandb>         while True:
wandb>             try:
wandb> >               n_copied = os.copy_file_range(infd, outfd, blocksize, offset_dst=offset)
wandb>                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wandb> E               Failed: Timeout (>1024.0s) from pytest-timeout.
wandb>
wandb> /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/shutil.py:154: Failed
```
