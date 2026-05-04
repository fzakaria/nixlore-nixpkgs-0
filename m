From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Mon, 04 May 2026 16:22:37 +0000
Message-ID: <514964.c4372650769@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4372650769
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another fallout of 8281160d1586ddae424604feb46a84c4d414fc1b  `file: 5.45 -> 5.47` on `staging` is `python3Packages.python-magic`:

```
$ nix build --no-link -f. -L python3Packages.python-magic
...
python3.13-python-magic> FAILED test/libmagic_test.py::MagicTestCase::test_detect_from_content - AssertionError: 'PDF document, version %.%, 2 page(s)' not found in ('PDF d...
python3.13-python-magic> FAILED test/python_magic_test.py::MagicTest::test_descriptions - AssertionError: 'PDF document, version %.%, 2 page(s)' not found in ('PDF d...
python3.13-python-magic> FAILED test/python_magic_test.py::MagicTest::test_mime_types - AssertionError: 'application/vnd.apache.parquet' not found in ('application...
python3.13-python-magic> ============= 3 failed, 15 passed, 2 skipped, 3 warnings in 0.08s ==============
```
