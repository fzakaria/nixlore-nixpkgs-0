From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Wed, 05 Nov 2025 20:52:19 +0000
Message-ID: <457185.c3493368147@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3493368147
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `mdbook` (`nix` build depend) broke in` staging` as:

```
$ nix build --no-link -f. mdbook -L
...
mdbook> test test::failing_tests ... FAILED
...
mdbook> failures:
mdbook>
mdbook> ---- test::failing_tests stdout ----
mdbook>
mdbook> thread 'test::failing_tests' (5314) panicked at tests/testsuite/book_test.rs:363:17:
mdbook>
mdbook> ---- expected: tests/testsuite/test.rs:29:28
mdbook> ++++ actual:   stderr
mdbook>    1    1 | [TIMESTAMP] [INFO] (mdbook::book): Testing chapter 'Failing Tests': "failing.md"
mdbook>    2    2 | [TIMESTAMP] [ERROR] (mdbook::book): rustdoc returned an error:
mdbook>    3    3 |
mdbook>    4    4 | --- stdout
mdbook>    5    5 |
mdbook>    6    6 | ...
mdbook>    7    7 | test failing.md - Failing_Tests (line 3) ... FAILED
mdbook>    8      - ...
mdbook>    9      - thread 'main' panicked at failing.md:3:1:
mdbook>         8 +
mdbook>         9 + failures:
mdbook>        10 +
mdbook>        11 + ---- failing.md - Failing_Tests (line 3) stdout ----
mdbook>        12 + Test executable failed ([EXIT_STATUS]: 101).
mdbook>        13 +
mdbook>        14 + stderr:
mdbook>        15 +
mdbook>        16 + thread 'main' (5728) panicked at failing.md:3:1:
mdbook>   10   17 | fail
mdbook>   11      - ...
mdbook>        18 + note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
mdbook>        19 +
mdbook>        20 +
mdbook>        21 +
mdbook>        22 + failures:
mdbook>        23 +     failing.md - Failing_Tests (line 3)
mdbook>        24 +
mdbook>        25 + test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.13s
mdbook>        26 +
mdbook>        27 +
mdbook>        28 + --- stderr
mdbook>        29 +
mdbook>   12   30 | [TIMESTAMP] [INFO] (mdbook::book): Testing chapter 'Failing Include': "failing_include.md"
mdbook>   13   31 | [TIMESTAMP] [ERROR] (mdbook::book): rustdoc returned an error:
mdbook>   14   32 |
mdbook>   15   33 | --- stdout
mdbook>   16      - ...
mdbook>        34 +
mdbook>        35 + running 1 test
mdbook>   17   36 | test failing_include.md - Failing_Include (line 3) ... FAILED
mdbook>   18      - ...
mdbook>   19      - thread 'main' panicked at failing_include.md:3:1:
mdbook>        37 +
mdbook>        38 + failures:
mdbook>        39 +
mdbook>        40 + ---- failing_include.md - Failing_Include (line 3) stdout ----
mdbook>        41 + Test executable failed ([EXIT_STATUS]: 101).
mdbook>        42 +
mdbook>        43 + stderr:
mdbook>        44 +
mdbook>        45 + thread 'main' (5954) panicked at failing_include.md:3:1:
mdbook>   20   46 | failing!
mdbook>   21      - ...
mdbook>        47 + note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
mdbook>        48 +
mdbook>        49 +
mdbook>        50 +
mdbook>        51 + failures:
mdbook>        52 +     failing_include.md - Failing_Include (line 3)
mdbook>        53 +
mdbook>        54 + test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.14s
mdbook>        55 +
mdbook>        56 +
mdbook>        57 + --- stderr
mdbook>        58 +
mdbook>   22   59 | [TIMESTAMP] [ERROR] (mdbook::utils): Error: One or more tests failed
mdbook>
mdbook> Update with SNAPSHOTS=overwrite
mdbook>
mdbook> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
mdbook>
mdbook>
mdbook> failures:
mdbook>     test::failing_tests
mdbook>
mdbook> test result: FAILED. 71 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 18.50s
```
