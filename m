From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometheus-flask-exporter: skip test that breaks under prometheus-client 0.24
Date: Sun, 10 May 2026 12:34:22 +0000
Message-ID: <518679.c4415295885@nixpkgs.nixlore.dev>
In-Reply-To: <518679@nixpkgs.nixlore.dev>
References: <518679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518679#issuecomment-4415295885
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518679`
Commit: [`f86e2c0a6af0959807a3485ce5ac4ae54d971ef6`](https://github.com/NixOS/nixpkgs/commit/f86e2c0a6af0959807a3485ce5ac4ae54d971ef6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f86e2c0a6af0959807a3485ce5ac4ae54d971ef6..pull/518679/head))
Merge: [`bb7e1e3f7cb3e1ef6c3199b6bdf9743343c5cecf`](https://github.com/NixOS/nixpkgs/commit/bb7e1e3f7cb3e1ef6c3199b6bdf9743343c5cecf)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25628681400

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.prometheus-flask-exporter
- python313Packages.prometheus-flask-exporter.dist
- python314Packages.prometheus-flask-exporter
- python314Packages.prometheus-flask-exporter.dist
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.prometheus-flask-exporter
- python313Packages.prometheus-flask-exporter.dist
- python314Packages.prometheus-flask-exporter
- python314Packages.prometheus-flask-exporter.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.prometheus-flask-exporter
- python313Packages.prometheus-flask-exporter.dist
- python314Packages.prometheus-flask-exporter
- python314Packages.prometheus-flask-exporter.dist

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `x86_64-darwin`

python313Packages.prometheus-flask-exporter
<pre>    File &quot;/nix/store/qxhk8kqqbdacvzx40z3jmrq1z5j15nxy-python3.13-werkzeug-3.1.6/lib/python3.13/site-packages/werkzeug/serving.py&quot;, line 782, in __init__
      sys.exit(1)
      ~~~~~~~~^^^
  SystemExit: 1

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
  /nix/store/4i94raggkbz6prvxhw0qmx71hyd87ga4-python3.13-prometheus-client-0.24.1/lib/python3.13/site-packages/prometheus_client/multiprocess.py:27: DeprecationWarning: prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR
    warnings.warn(&quot;prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_endpoint.py::EndpointTest::test_http_server - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
====== 1 failed, 71 passed, 5 skipped, 2 deselected, 22 warnings in 8.90s ======</pre>

python314Packages.prometheus-flask-exporter
<pre>    File &quot;/nix/store/w44f8myskw6026gf4vmvbd06p3iiwi1n-python3.14-werkzeug-3.1.6/lib/python3.14/site-packages/werkzeug/serving.py&quot;, line 782, in __init__
      sys.exit(1)
      ~~~~~~~~^^^
  SystemExit: 1

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
  /nix/store/ymyszwgpq3y6l4wrpadvwn83vjnnzs81-python3.14-prometheus-client-0.24.1/lib/python3.14/site-packages/prometheus_client/multiprocess.py:27: DeprecationWarning: prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR
    warnings.warn(&quot;prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_endpoint.py::EndpointTest::test_http_server - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
====== 1 failed, 71 passed, 5 skipped, 2 deselected, 22 warnings in 8.88s ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.prometheus-flask-exporter
- python313Packages.prometheus-flask-exporter.dist
- python314Packages.prometheus-flask-exporter
- python314Packages.prometheus-flask-exporter.dist

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `aarch64-darwin`

python313Packages.prometheus-flask-exporter
<pre>    File &quot;/nix/store/vygk4rdm9f8awzzrz88ins2scka3w2hk-python3.13-werkzeug-3.1.6/lib/python3.13/site-packages/werkzeug/serving.py&quot;, line 782, in __init__
      sys.exit(1)
      ~~~~~~~~^^^
  SystemExit: 1

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
  /nix/store/9m0bbfxl4hlwfkwaf60jsgpbg1j51y4y-python3.13-prometheus-client-0.24.1/lib/python3.13/site-packages/prometheus_client/multiprocess.py:27: DeprecationWarning: prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR
    warnings.warn(&quot;prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_endpoint.py::EndpointTest::test_http_server - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
====== 1 failed, 71 passed, 5 skipped, 2 deselected, 22 warnings in 7.57s ======</pre>

python314Packages.prometheus-flask-exporter
<pre>    File &quot;/nix/store/akla5ww3z4nwq6gwz522ns122cip9gzd-python3.14-werkzeug-3.1.6/lib/python3.14/site-packages/werkzeug/serving.py&quot;, line 782, in __init__
      sys.exit(1)
      ~~~~~~~~^^^
  SystemExit: 1

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
tests/test_extensions.py::ExtensionsTest::test_prometheus_multiproc_env_var_change
  /nix/store/5ib0q2y9mqwgr6d0kfysskk15qdamcir-python3.14-prometheus-client-0.24.1/lib/python3.14/site-packages/prometheus_client/multiprocess.py:27: DeprecationWarning: prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR
    warnings.warn(&quot;prometheus_multiproc_dir variable has been deprecated in favor of the upper case naming PROMETHEUS_MULTIPROC_DIR&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_endpoint.py::EndpointTest::test_http_server - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
====== 1 failed, 71 passed, 5 skipped, 2 deselected, 22 warnings in 7.04s ======</pre>
