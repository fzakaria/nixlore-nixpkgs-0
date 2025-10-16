From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.holistic-trace-analysis: fix tests on Darwin
Date: Thu, 16 Oct 2025 20:53:55 +0000
Message-ID: <452716.c3412805335@nixpkgs.nixlore.dev>
In-Reply-To: <452716@nixpkgs.nixlore.dev>
References: <452716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452716#issuecomment-3412805335
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452716`
Commit: `ece55fc30c30c63e425244353346d7813dfca96e`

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
<pre>tests/test_trace_analysis.py: 26 warnings
  /nix/var/nix/builds/nix-build-python3.12-HolisticTraceAnalysis-0.5.0.drv-0/b/source/hta/analyzers/breakdown_analysis.py:517: FutureWarning:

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
FAILED tests/test_critical_path_analysis.py::CriticalPathAnalysisTestCase::test_critical_path_overlaid_trace - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/path_does_not_exist/overlaid_critical_path_benchmark_result_493459_1694039959_trace.json.gz&#x27;
= 1 failed, 122 passed, 9 skipped, 1 deselected, 130 warnings in 165.63s (0:02:45) =</pre>
