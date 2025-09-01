From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mat2: fix broken test
Date: Mon, 01 Sep 2025 21:30:12 +0000
Message-ID: <439328.c3243279260@nixpkgs.nixlore.dev>
In-Reply-To: <439328@nixpkgs.nixlore.dev>
References: <439328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439328#issuecomment-3243279260
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

metadata-cleaner builds and works now but it seems that python312Packages.mat2 broke?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439328`
Commit: `79d8a14e1dd9029259a24f3503a9450088fe132d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.mat2
- python312Packages.mat2.dist

  :white_check_mark: 3 packages built:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner

---

Error logs: `x86_64-linux`

python312Packages.mat2
<pre>tests/test_libmat2.py::TestCleaningArchives::test_tar
  /build/source/tests/test_libmat2.py:730: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarbz2
  /build/source/tests/test_libmat2.py:800: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_targz
  /build/source/tests/test_libmat2.py:765: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarxz
  /build/source/tests/test_libmat2.py:835: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_libmat2.py::TestCleaning::test_html - AssertionError: ValueError not raised
============ 1 failed, 124 passed, 70 warnings in 66.08s (0:01:06) =============</pre>
