From: "DutchGerman" <DutchGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.weasyprint: 66.0 -> 68.0
Date: Tue, 20 Jan 2026 10:31:04 +0000
Message-ID: <481900.c3772159408@nixpkgs.nixlore.dev>
In-Reply-To: <481900@nixpkgs.nixlore.dev>
References: <481900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481900#issuecomment-3772159408
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or rather: Did you actually succeed in building this? This must have failed before the rebase already.

I thought I did, but obviously I did something wrong.

I currently did the following things:

- Update python3Packages.tinycss2: 1.4.0 -> 1.5.1
- Update python3Packages.pillow: 1.12.0 -> 1.12.1
  -  Without, a large part of the tests fail.

And now run into 1 failing tests

```
 Last 25 log lines:
       >         """Helper testing the size of the image and the pixels values."""
       >         expected_width, expected_height, expected_pixels = parse_pixels(
       >             expected_pixels)
       >         width, height, pixels = html_to_pixels(html)
       > >       assert (expected_width, expected_height) == (width, height), (
       >                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >             'Images do not have the same sizes:\n'
       >             f'- expected: {expected_width} × {expected_height}\n'
       >             f'- result: {width} × {height}')
       > E       AssertionError: Images do not have the same sizes:
       > E       - expected: 20 × 4
       > E       - result: 20 × 6
       >
       > tests/draw/__init__.py:57: AssertionError
       > ------------------------------ Captured log call -------------------------------
       > INFO     weasyprint.progress:__init__.py:162 Step 1 - Fetching and parsing HTML - HTML string
       > INFO     weasyprint.progress:__init__.py:290 Step 2 - Fetching and parsing CSS - CSS string
       > INFO     weasyprint.progress:__init__.py:78 Step 3 - Applying CSS
       > INFO     weasyprint.progress:document.py:174 Step 4 - Creating formatting structure
       > INFO     weasyprint.progress:page.py:999 Step 5 - Creating layout - Page 1
       > INFO     weasyprint.progress:__init__.py:123 Step 6 - Creating PDF
       > INFO     weasyprint.progress:__init__.py:248 Step 7 - Adding PDF metadata
       > =========================== short test summary info ============================
       > FAILED tests/draw/svg/test_text.py::test_text_stroke - AssertionError: Images do not have the same sizes:
       > ===== 1 failed, 3777 passed, 41 deselected, 38 xfailed in 64.73s (0:01:04) =====
```

Is this a case of, digging deeper into why this one test fails, or disabling this specific tests?

Another question, Should I add the updates of `pillow` and `tinycss2` in this PR, or do they need to be seperete onces?
