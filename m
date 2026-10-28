From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.23.6 -> 1.23.7
Date: Wed, 28 Oct 2026 14:07:16 +0000
Message-ID: <579995.r5683966748@nixpkgs.nixlore.dev>
In-Reply-To: <579995@nixpkgs.nixlore.dev>
References: <579995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579995#pullrequestreview-5683966748
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

hash matches, build is good, passthru tests pass except `python314Packages.pillow-heif` which fails with
```
 =============================== warnings summary ===============================
 tests/read_test.py: 35 warnings
   /nix/store/b2nrcnylfq9mq6r3j31q5pl3ydgfhm22-python3.14-pillow-12.3.0/lib/python3.14/site-packages/PIL/Image.py:1612: UserWarning: XMP data cannot be read without defusedxml dependency
     warnings.warn("XMP data cannot be read without defusedxml dependency")

 -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
 =========================== short test summary info ============================
 FAILED tests/numpy_test.py::test_numpy_disable_stride_removal[images/heif/RGBA_10__29x100.heif] - assert (100, 72, 4) == (100, 64, 4)
 FAILED tests/numpy_test.py::test_numpy_disable_stride_removal[images/heif/RGBA_12__29x100.heif] - assert (100, 72, 4) == (100, 64, 4)
 FAILED tests/read_test.py::test_heif_corrupted_open[img_path1] - TypeError: 'NoneType' object is not subscriptable
 FAILED tests/thumbnails_test.py::test_pillow_draft_broken_thumbnail - ValueError: Invalid input: Unspecified: NAL stream was rejected because a
```
Tried it a couple times and didn't go away. Unsure how big a deal. I'll leave it to you to decide whether to merge now or debug.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
