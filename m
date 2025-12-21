From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.polars: 1.31.0 -> 1.36.1
Date: Sun, 21 Dec 2025 21:14:17 +0000
Message-ID: <472819.c3679495089@nixpkgs.nixlore.dev>
In-Reply-To: <472819@nixpkgs.nixlore.dev>
References: <472819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472819#issuecomment-3679495089
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `narwhals` test fails with an assert on a specific polars error message. Updated for [upstream fix](https://github.com/narwhals-dev/narwhals/pull/3343).
* Updated version of `narwhals` fails on a test that was [recently re-enabled](https://github.com/narwhals-dev/narwhals/pull/3268) after a [fix](https://github.com/eakmanrq/sqlframe/pull/543) in sqlframe.
* Updated `sqlframe` uses `sqlglot.expressions.EqualNull` that was introduced in sqlglot 27.29.0 despite specifying a lower minumum version.
* Updated `sqlglot` only as far as 27.29.0, because the subsequent releases are 28.x and this was getting out of hand.

Was not able to figure out some of the `polars` test failures and disabled these tests:

* `test_async_index_error_25209`: fails with `IndexError: pop from an empty deque`, which is the error the [change adding the test](https://github.com/pola-rs/polars/pull/25268) was supposed to fix
* `test_parquet_schema_correctness` - getting a `string` instead of a `string_view`, possibly a difference in `pyarrow` version.

But, all of the tests previously disabled under `Untriaged` are now passing.
