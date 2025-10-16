From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.holistic-trace-analysis: fix tests on Darwin
Date: Thu, 16 Oct 2025 20:37:34 +0000
Message-ID: <452716.c3412759022@nixpkgs.nixlore.dev>
In-Reply-To: <452716@nixpkgs.nixlore.dev>
References: <452716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452716#issuecomment-3412759022
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452716`
Commit: `b925c9e917fe5a4543db7ce6cc405c5645284818`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist

  :white_check_mark: 3 packages built:

- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

python312Packages.holistic-trace-analysis
<pre>
  Downcasting behavior in `replace` is deprecated and will be removed in a future version. To retain the old behavior, explicitly call `result.infer_objects(copy=False)`. To opt-in to the future behavior, set `pd.set_option(&#x27;future.no_silent_downcasting&#x27;, True)`

tests/test_trace_call_stack.py::CallStackTestCase::test_get_leaf_nodes
tests/test_trace_call_stack.py::CallStackTestCase::test_get_path_to_root
tests/test_trace_call_stack.py::CallStackTestCase::test_get_paths_to_leaves
  /nix/var/nix/builds/nix-build-python3.12-HolisticTraceAnalysis-0.5.0.drv-0/b/source/hta/common/trace_call_stack.py:247: SettingWithCopyWarning:

  A value is trying to be set on a copy of a slice from a DataFrame.
  Try using .loc[row_indexer,col_indexer] = value instead

  See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_symbol_table.py::TraceSymbolTableTestCase::test_add_symbols_multi_processing - EOFError
FAILED tests/test_symbol_table.py::TraceSymbolTableTestCase::test_query_symbols_multi_processes - EOFError
FAILED tests/test_symbol_table.py::TraceSymbolTableTestCase::test_symbol_pattern_match - EOFError
= 3 failed, 133 passed, 9 skipped, 1 deselected, 130 warnings in 168.35s (0:02:48) =</pre>
