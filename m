From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.9 -> 3.8.10
Date: Sat, 17 Oct 2026 20:38:16 +0000
Message-ID: <574213.c6240647128@nixpkgs.nixlore.dev>
In-Reply-To: <574213@nixpkgs.nixlore.dev>
References: <574213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574213#issuecomment-6240647128
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke `python3Packages.libarchive-c` in` staging` as:
```
tests/test_entry.py:106: AssertionError
__________________________ test_writing_entry_digests __________________________

tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_writing_entry_digests0')

    @pytest.mark.xfail(
        condition=ffi.version_number() < 3008000,
        reason="libarchive < 3.8",
    )
    def test_writing_entry_digests(tmpdir):
        archive_path = str(tmpdir / 'mtree')
        options = ','.join(fake_hashes.keys())
        with file_writer(archive_path, 'mtree', options=options) as archive:
            # Add an empty file, with fake hashes.
            archive.add_file_from_memory('empty.txt', 42, (), stored_digests=fake_hashes)
        with open(archive_path) as f:
            libarchive_mtree = f.read()

        # rmd160 might be missing if openssl >= 3.0 is used without "legacy providers"
        expected = (mtree if 'rmd160' in libarchive_mtree else
                    ' '.join(item for item in mtree.split(' ') if 'rmd160' not in item))

>       assert libarchive_mtree == expected
E       AssertionError: assert '#mtree\n./em...12121212121\n' == '#mtree\n./em...12121212121\n'
E
E           #mtree
E         - ./empty.txt nlink=0 time=0.0 mode=664 gid=0 uid=0 type=file size=42 md5digest=21212121212121212121212121212121 rmd160digest=2121212121212121212121212121212121212121 sha1digest=2121212121212121212121212121212121212121 sha256digest=2121212121212121212121212121212121212121212121212121212121212121 sha384digest=212121212121212121212121212121212121212121212121212121212121212121212121212121212121212121212121 sha512digest=21212121212121212121212121212121212121212121212121212121212121212121212121212121212121212121212121212121212...
E
E         ...Full output truncated (3 lines hidden), use '-vv' to show

tests/test_entry.py:194: AssertionError
=========================== short test summary info ============================
FAILED tests/test_entry.py::test_check_archiveentry_using_python_testtar - assert "Unsupported ...ibute 'gname'" == 'Damaged tar archive'
FAILED tests/test_entry.py::test_check_archiveentry_with_unicode_and_binary_entries_zip2 - AssertionError: assert {'path': 'a/'...': False, ...} == {'gid': 0, 'i...':...
FAILED tests/test_entry.py::test_writing_entry_digests - AssertionError: assert '#mtree\n./em...12121212121\n' == '#mtree\n./em...12...
```
