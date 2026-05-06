From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Wed, 06 May 2026 13:40:42 +0000
Message-ID: <514964.c4388645752@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4388645752
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with file/file@c54605718190ad8fe9c25cb475f1f32ca7cd54f7, `python-magic`'s tests seem to fail because file has changed the output a bit for Parquet files since the tests expect very specific values. The MIME type is now `application/vnd.apache.parquet` instead of `application/octet-stream`, and the regular output is now `Apache Parquet file` instead of just `Apache Parquet`. Is that something we should worry about?

Relevant test code here: <https://github.com/ahupp/python-magic/blob/ff3e0498e87a4e4f19c90d8e20456aee78dc37a8/test/python_magic_test.py#L91-L95>
```
test/python_magic_test.py:108:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/python_magic_test.py:53: in assert_values
    self.assertIn(value, expected_value)
E   AssertionError: 'Apache Parquet file' not found in ('Apache Parquet', 'Par archive data')
__________________________ MagicTest.test_mime_types ___________________________

self = <test.python_magic_test.MagicTest testMethod=test_mime_types>

    def test_mime_types(self):
        dest = os.path.join(MagicTest.TESTDATA_DIR,
                            b'\xce\xbb'.decode('utf-8'))
        shutil.copyfile(os.path.join(MagicTest.TESTDATA_DIR, 'lambda'), dest)
        try:
            m = magic.Magic(mime=True)
>           self.assert_values(m, {
                'magic._pyc_': ('application/octet-stream', 'text/x-bytecode.python', 'application/x-bytecode.python'),
                'test.pdf': 'application/pdf',
                'test.gz': ('application/gzip', 'application/x-gzip'),
                'test.snappy.parquet': 'application/octet-stream',
                'text.txt': 'text/plain',
                b'\xce\xbb'.decode('utf-8'): 'text/plain',
                b'\xce\xbb': 'text/plain',
            })

test/python_magic_test.py:92:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/python_magic_test.py:53: in assert_values
    self.assertIn(value, expected_value)
E   AssertionError: 'application/vnd.apache.parquet' not found in ('application/octet-stream',)
=============================== warnings summary ===============================
test/libmagic_test.py::MagicTestCase::test_detect_from_content
test/libmagic_test.py::MagicTestCase::test_detect_from_filename
test/libmagic_test.py::MagicTestCase::test_detect_from_fobj
  /build/source/magic/__init__.py:437: PendingDeprecationWarning: Using compatibility mode with libmagic's python binding. See https://github.com/ahupp/python-magic/blob/master/COMPAT.md for details.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/python_magic_test.py::MagicTest::test_descriptions - AssertionError: 'Apache Parquet file' not found in ('Apache Parquet', 'Par ...
FAILED test/python_magic_test.py::MagicTest::test_mime_types - AssertionError: 'application/vnd.apache.parquet' not found in ('application...
============= 2 failed, 16 passed, 2 skipped, 3 warnings in 0.10s ==============
```
