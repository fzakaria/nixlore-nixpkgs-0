From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: drop pcre
Date: Sat, 30 May 2026 17:01:41 +0000
Message-ID: <525974.c4583497686@nixpkgs.nixlore.dev>
In-Reply-To: <525974@nixpkgs.nixlore.dev>
References: <525974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525974#issuecomment-4583497686
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unblob test failure is already present on master without this patch.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525974`
Commit: `f4da1f458e15a76a3d8b8bf2a5c48ab5a7748a62`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- unblob

  :white_check_mark: 11 packages built:

- noseyparker
- python313Packages.pyperscan
- python314Packages.pyperscan
- rimsort
- rspamd
- rspamd-trainer
- secretscanner
- solanum
- suricata
- todds
- vectorscan

---

unblob
<pre>
=================================== FAILURES ===================================
_________________ test_extractall_ignores_gnu_timestamp_prefix _________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0')

    def test_extractall_ignores_gnu_timestamp_prefix(tmp_path):
        tar_path = tmp_path / "broken-gnu.tar"
        tar_path.write_bytes(_build_gnu_tar_with_timestamp_prefix())

        extractor = SafeTarFile(tar_path)
        try:
            with warnings.catch_warnings(record=True) as caught:
                warnings.simplefilter("error", DeprecationWarning)
                extractor.extractall(tmp_path / "extract")  # noqa: S202
        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
>       assert (tmp_path / "extract" / "Vagrantfile").is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath('/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0') / 'extract') / 'Vagrantfile').is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 4092 warnings
  /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1512) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
=== 1 failed, 1039 passed, 1 skipped, 4 deselected, 4092 warnings in 59.85s ====
</pre>
