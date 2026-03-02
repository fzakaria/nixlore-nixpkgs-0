From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.zarr: 3.1.1 -> 3.1.5
Date: Mon, 02 Mar 2026 15:41:06 +0000
Message-ID: <492477.c3985160389@nixpkgs.nixlore.dev>
In-Reply-To: <492477@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477#issuecomment-3985160389
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small correction: `python313Package.arviz` doesn't fail on `master`, and does fail with this update with errors related to `zarr`:

```
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_deterministic - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_array[sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_dataset[None-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_dataset[mu-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_dataset[var_names2-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_nan[False-4-None-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_nan[False-4-1-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_nan[False-4-2-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[None-4] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[None-100] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[1-4] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[1-100] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[2-4] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[2-100] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics_numba.py::test_numba_mcse[sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_bokeh.py::test_plot_mcse[kwargs5] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_bokeh.py::test_plot_mcse[kwargs6] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_matplotlib.py::test_plot_mcse[kwargs5] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_matplotlib.py::test_plot_mcse[kwargs6] - TypeError: only 0-dimensional arrays can be converted to Python scalars
```

However [version 1.0.0 of it just got released](https://github.com/arviz-devs/arviz/releases), so I don't think these test failures are a blocker to this PR. cc @OmnipotentEntity .
