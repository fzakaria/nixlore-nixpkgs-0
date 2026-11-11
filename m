From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plugincode: fix with pluggy 1.7
Date: Wed, 11 Nov 2026 09:23:14 +0000
Message-ID: <586403.c6792086611@nixpkgs.nixlore.dev>
In-Reply-To: <586403@nixpkgs.nixlore.dev>
References: <586403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586403#issuecomment-6792086611
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586403`
Commit: `9a0906a97024a2660aef1e1cef3b52ecb9eea29d`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- python314Packages.extractcode
- python313Packages.extractcode
- python314Packages.scancode-toolkit
- python314Packages.lookup-license
- python313Packages.lookup-license
- python313Packages.scancode-toolkit
- lookup-license
- sbom-compliance-tool

  ✅ 10 packages built:

- python314Packages.plugincode
- python314Packages.extractcode-7z
- python314Packages.typecode-libmagic
- python314Packages.typecode
- python313Packages.plugincode
- python313Packages.extractcode-7z
- python313Packages.typecode-libmagic
- python314Packages.extractcode-libarchive
- python313Packages.extractcode-libarchive
- python313Packages.typecode

---

python314Packages.extractcode
<pre>tests/test_archive.py::TestAr::test_extract_ar_verify_dates
tests/test_archive.py::TestAr::test_extract_ar_verify_dates
  /nix/store/5ygw1ijgj3n3c8igfwxn07hwh6r0bqxm-python3.14-commoncode-32.4.2/lib/python3.14/site-packages/commoncode/date.py:28: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    utc_date = datetime.utcfromtimestamp(mtime)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_permissions_libarchive - AssertionError: assert [&#x27;zlib.pyd&#x27;, ... &#x27;zlib_3.pyd&#x27;] == [&#x27;test_dir: f...b_...
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_permissions - AssertionError: assert [&#x27;zlib.pyd&#x27;, ... &#x27;zlib_3.pyd&#x27;] == [&#x27;test_dir: f...b_...
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_relative_path_and_backslashes_in_names_libarch - AssertionError: Exception not raised
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_relative_path_libarch - AssertionError: Exception not raised
FAILED tests/test_extract.py::TestExtract::test_extract_directory_of_windows_ar_archives - AssertionError: assert [&#x27;gsdll32.lib..._12.dll&#x27;, ...] == [&#x27;test_dir: f..._1...
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch
===== 5 failed, 490 passed, 30 skipped, 7 xfailed, 103 warnings in 11.70s ======</pre>

python313Packages.extractcode
<pre>tests/test_archive.py::TestAr::test_extract_ar_verify_dates
tests/test_archive.py::TestAr::test_extract_ar_verify_dates
  /nix/store/6pj238bz59p1sp3apyrs1krrhswg0kr9-python3.13-commoncode-32.4.2/lib/python3.13/site-packages/commoncode/date.py:28: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    utc_date = datetime.utcfromtimestamp(mtime)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_permissions_libarchive - AssertionError: assert [&#x27;zlib.pyd&#x27;, ... &#x27;zlib_3.pyd&#x27;] == [&#x27;test_dir: f...b_...
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_permissions - AssertionError: assert [&#x27;zlib.pyd&#x27;, ... &#x27;zlib_3.pyd&#x27;] == [&#x27;test_dir: f...b_...
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_relative_path_and_backslashes_in_names_libarch - AssertionError: Exception not raised
FAILED tests/test_extract.py::TestExtract::test_extract_directory_of_windows_ar_archives - AssertionError: assert [&#x27;gsdll32.lib..._12.dll&#x27;, ...] == [&#x27;test_dir: f..._1...
FAILED tests/test_archive.py::TestAr::test_extract_ar_with_relative_path_libarch - AssertionError: Exception not raised
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch
====== 5 failed, 490 passed, 30 skipped, 7 xfailed, 79 warnings in 11.84s ======</pre>
