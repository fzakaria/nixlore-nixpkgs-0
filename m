From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readstat: fix build failure
Date: Wed, 16 Jul 2025 19:43:52 +0000
Message-ID: <425879.c3080046582@nixpkgs.nixlore.dev>
In-Reply-To: <425879@nixpkgs.nixlore.dev>
References: <425879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425879#issuecomment-3080046582
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425879`
Commit: `640f8b0b2eb88296446d4722568b8408a48cdaa1`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 32 packages built:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- readstat
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

python312Packages.pandera
<pre>
tests/strategies/test_strategies.py: 24 warnings
  /private/tmp/nix-build-python3.12-pandera-0.24.0.drv-0/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /private/tmp/nix-build-python3.12-pandera-0.24.0.drv-0/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/polars/test_polars_dtypes.py::test_polars_nested_dtypes_try_coercion[coercible_dtype3-noncoercible_dtype3-data3] - assert False
 +  where False = equals(shape: (1, 1)\n┌─────────────────┐\n│ 0               │\n│ ---             │\n│ list[str]       │\n╞═════════════════╡\n│ ["a", "b", "c"] │\n└─────────────────┘)
 +    where equals = shape: (0, 1)\n┌───────────┐\n│ 0         │\n│ ---       │\n│ list[str] │\n╞═══════════╡\n└───────────┘.equals
 +      where shape: (0, 1)\n┌───────────┐\n│ 0         │\n│ ---       │\n│ list[str] │\n╞═══════════╡\n└───────────┘ = select(<Expr ['col("0")'] at 0x3534947D0>)
 +        where select = shape: (0, 2)\n┌───────────┬──────────────┐\n│ 0         ┆ check_output │\n│ ---       ┆ ---          │\n│ list[str] ┆ bool         │\n╞═══════════╪══════════════╡\n└───────────┴──────────────┘.select
 +          where shape: (0, 2)\n┌───────────┬──────────────┐\n│ 0         ┆ check_output │\n│ ---       ┆ ---          │\n│ list[str] ┆ bool         │\n╞═══════════╪══════════════╡\n└───────────┴──────────────┘ = ParserError("Could not coerce  LazyFrame with schema Schema({'0': List(String)}) into type List(Int64)").failure_cases
 +    and   shape: (1, 1)\n┌─────────────────┐\n│ 0               │\n│ ---             │\n│ list[str]       │\n╞═════════════════╡\n│ ["a", "b", "c"] │\n└─────────────────┘ = collect()
 +      where collect = <LazyFrame at 0x3511D8050>.collect
= 1 failed, 3391 passed, 47 skipped, 12 deselected, 8 xfailed, 7629 warnings in 126.15s (0:02:06) =</pre>

python313Packages.pandera
<pre>
tests/strategies/test_strategies.py: 24 warnings
  /private/tmp/nix-build-python3.13-pandera-0.24.0.drv-0/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val <= x <= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /private/tmp/nix-build-python3.13-pandera-0.24.0.drv-0/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn't have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/polars/test_polars_dtypes.py::test_polars_nested_dtypes_try_coercion[coercible_dtype3-noncoercible_dtype3-data3] - assert False
 +  where False = equals(shape: (1, 1)\n┌─────────────────┐\n│ 0               │\n│ ---             │\n│ list[str]       │\n╞═════════════════╡\n│ ["a", "b", "c"] │\n└─────────────────┘)
 +    where equals = shape: (0, 1)\n┌───────────┐\n│ 0         │\n│ ---       │\n│ list[str] │\n╞═══════════╡\n└───────────┘.equals
 +      where shape: (0, 1)\n┌───────────┐\n│ 0         │\n│ ---       │\n│ list[str] │\n╞═══════════╡\n└───────────┘ = select(<Expr ['col("0")'] at 0x3221F7950>)
 +        where select = shape: (0, 2)\n┌───────────┬──────────────┐\n│ 0         ┆ check_output │\n│ ---       ┆ ---          │\n│ list[str] ┆ bool         │\n╞═══════════╪══════════════╡\n└───────────┴──────────────┘.select
 +          where shape: (0, 2)\n┌───────────┬──────────────┐\n│ 0         ┆ check_output │\n│ ---       ┆ ---          │\n│ list[str] ┆ bool         │\n╞═══════════╪══════════════╡\n└───────────┴──────────────┘ = ParserError("Could not coerce  LazyFrame with schema Schema({'0': List(String)}) into type List(Int64)").failure_cases
 +    and   shape: (1, 1)\n┌─────────────────┐\n│ 0               │\n│ ---             │\n│ list[str]       │\n╞═════════════════╡\n│ ["a", "b", "c"] │\n└─────────────────┘ = collect()
 +      where collect = <LazyFrame at 0x3504F5D60>.collect
= 1 failed, 3386 passed, 47 skipped, 17 deselected, 8 xfailed, 7629 warnings in 128.62s (0:02:08) =</pre>
