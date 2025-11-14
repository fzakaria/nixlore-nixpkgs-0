From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.langchain: fix build
Date: Fri, 14 Nov 2025 10:06:50 +0000
Message-ID: <461518.c3531956904@nixpkgs.nixlore.dev>
In-Reply-To: <461518@nixpkgs.nixlore.dev>
References: <461518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461518#issuecomment-3531956904
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failures are due to pyarrow (https://github.com/NixOS/nixpkgs/issues/461396), `langchain-*` failures probably due to the langchain v1 bump.

## `nixpkgs-review` result for [#461518](https://github.com/NixOS/nixpkgs/pull/461518)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461518`
Commit: [`85857bfbc201ecdbdd7b7befa7560ad13acaab00`](https://github.com/NixOS/nixpkgs/commit/85857bfbc201ecdbdd7b7befa7560ad13acaab00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85857bfbc201ecdbdd7b7befa7560ad13acaab00..pull/461518/head))
Merge: [`ba85739a754d96bc5cf69896a2d3bfec23d07e8b`](https://github.com/NixOS/nixpkgs/commit/ba85739a754d96bc5cf69896a2d3bfec23d07e8b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/19360278144

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 40 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---

Error logs: `x86_64-linux`

python312Packages.langchain-community
<pre>ERROR tests/unit_tests/callbacks/test_callback_manager.py
ERROR tests/unit_tests/callbacks/tracers/test_comet.py
ERROR tests/unit_tests/chains/test_api.py
ERROR tests/unit_tests/chains/test_graph_qa.py
ERROR tests/unit_tests/chains/test_llm.py
ERROR tests/unit_tests/chains/test_natbot.py
ERROR tests/unit_tests/chains/test_pebblo_retrieval.py
ERROR tests/unit_tests/chat_models/test_cloudflare_workersai.py
ERROR tests/unit_tests/chat_models/test_mlflow.py
ERROR tests/unit_tests/evaluation/test_loading.py
ERROR tests/unit_tests/load/test_dump.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cohere_rerank.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cross_encoder_reranker.py
ERROR tests/unit_tests/retrievers/test_ensemble.py
ERROR tests/unit_tests/retrievers/test_web_research.py
ERROR tests/unit_tests/storage/test_sql.py
ERROR tests/unit_tests/test_cache.py
ERROR tests/unit_tests/utilities/test_openapi.py
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
================ 1 deselected, 19 warnings, 21 errors in 19.51s ================</pre>

python312Packages.langchain-mongodb
<pre>ImportError while importing test module &#x27;/build/source/libs/partners/mongodb/tests/unit_tests/test_chat_message_histories.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/unit_tests/test_chat_message_histories.py:3: in &lt;module&gt;
    from langchain.memory import ConversationBufferMemory  # type: ignore[import-not-found]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named &#x27;langchain.memory&#x27;
=============================== warnings summary ===============================
langchain_mongodb/utils.py:90
  /build/source/libs/partners/mongodb/langchain_mongodb/utils.py:90: SyntaxWarning: invalid escape sequence &#x27;\ &#x27;
    MMR = argmax_{D_i ∈ R \ S} [λ * Sim(D_i, Q) - (1 - λ) * max_{D_j ∈ S} Sim(D_i, D_j)]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/unit_tests/test_chat_message_histories.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.80s ==========================</pre>

python312Packages.mmengine
<pre>  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, markupsafe._speedups, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, regex._regex, PIL._imaging, lmdb.cpython, kiwisolver._cext, google._upb._message, psutil._psutil_linux (total: 34)
/nix/store/3c17amb5ssq1zcpb0lmkr8n2h50i2km9-pytest-check-hook/nix-support/setup-hook: line 23:   672 Segmentation fault         (core dumped) /nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.langchain-community
<pre>ERROR tests/unit_tests/callbacks/test_callback_manager.py
ERROR tests/unit_tests/callbacks/tracers/test_comet.py
ERROR tests/unit_tests/chains/test_api.py
ERROR tests/unit_tests/chains/test_graph_qa.py
ERROR tests/unit_tests/chains/test_llm.py
ERROR tests/unit_tests/chains/test_natbot.py
ERROR tests/unit_tests/chains/test_pebblo_retrieval.py
ERROR tests/unit_tests/chat_models/test_cloudflare_workersai.py
ERROR tests/unit_tests/chat_models/test_mlflow.py
ERROR tests/unit_tests/evaluation/test_loading.py
ERROR tests/unit_tests/load/test_dump.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cohere_rerank.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cross_encoder_reranker.py
ERROR tests/unit_tests/retrievers/test_ensemble.py
ERROR tests/unit_tests/retrievers/test_web_research.py
ERROR tests/unit_tests/storage/test_sql.py
ERROR tests/unit_tests/test_cache.py
ERROR tests/unit_tests/utilities/test_openapi.py
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
================ 1 deselected, 19 warnings, 21 errors in 17.18s ================</pre>

python313Packages.langchain-mongodb
<pre>ImportError while importing test module &#x27;/build/source/libs/partners/mongodb/tests/unit_tests/test_chat_message_histories.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/unit_tests/test_chat_message_histories.py:3: in &lt;module&gt;
    from langchain.memory import ConversationBufferMemory  # type: ignore[import-not-found]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named &#x27;langchain.memory&#x27;
=============================== warnings summary ===============================
langchain_mongodb/utils.py:90
  /build/source/libs/partners/mongodb/langchain_mongodb/utils.py:90: SyntaxWarning: invalid escape sequence &#x27;\ &#x27;
    MMR = argmax_{D_i ∈ R \ S} [λ * Sim(D_i, Q) - (1 - λ) * max_{D_j ∈ S} Sim(D_i, D_j)]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/unit_tests/test_chat_message_histories.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 1.24s ==========================</pre>

python313Packages.mmengine
<pre>  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, markupsafe._speedups, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, regex._regex, PIL._imaging, lmdb.cpython, kiwisolver._cext, google._upb._message, psutil._psutil_linux (total: 34)
/nix/store/ab4v2qp7q426zrizz38d4jfx025xifdf-pytest-check-hook/nix-support/setup-hook: line 23:   672 Segmentation fault         (core dumped) /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :x: 22 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 40 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---

Error logs: `aarch64-linux`

python312Packages.langchain-community
<pre>ERROR tests/unit_tests/callbacks/test_callback_manager.py
ERROR tests/unit_tests/callbacks/tracers/test_comet.py
ERROR tests/unit_tests/chains/test_api.py
ERROR tests/unit_tests/chains/test_graph_qa.py
ERROR tests/unit_tests/chains/test_llm.py
ERROR tests/unit_tests/chains/test_natbot.py
ERROR tests/unit_tests/chains/test_pebblo_retrieval.py
ERROR tests/unit_tests/chat_models/test_cloudflare_workersai.py
ERROR tests/unit_tests/chat_models/test_mlflow.py
ERROR tests/unit_tests/evaluation/test_loading.py
ERROR tests/unit_tests/load/test_dump.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cohere_rerank.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cross_encoder_reranker.py
ERROR tests/unit_tests/retrievers/test_ensemble.py
ERROR tests/unit_tests/retrievers/test_web_research.py
ERROR tests/unit_tests/storage/test_sql.py
ERROR tests/unit_tests/test_cache.py
ERROR tests/unit_tests/utilities/test_openapi.py
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
================ 1 deselected, 19 warnings, 21 errors in 10.59s ================</pre>

python312Packages.langchain-mongodb
<pre>ImportError while importing test module &#x27;/build/source/libs/partners/mongodb/tests/unit_tests/test_chat_message_histories.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/unit_tests/test_chat_message_histories.py:3: in &lt;module&gt;
    from langchain.memory import ConversationBufferMemory  # type: ignore[import-not-found]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named &#x27;langchain.memory&#x27;
=============================== warnings summary ===============================
langchain_mongodb/utils.py:90
  /build/source/libs/partners/mongodb/langchain_mongodb/utils.py:90: SyntaxWarning: invalid escape sequence &#x27;\ &#x27;
    MMR = argmax_{D_i ∈ R \ S} [λ * Sim(D_i, Q) - (1 - λ) * max_{D_j ∈ S} Sim(D_i, D_j)]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/unit_tests/test_chat_message_histories.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.44s ==========================</pre>

python312Packages.mmengine
<pre>  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, markupsafe._speedups, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, regex._regex, PIL._imaging, lmdb.cpython, kiwisolver._cext, google._upb._message, psutil._psutil_linux (total: 34)
/nix/store/ja0q28ijb6yxnx028xd38ksr5ga4ggly-pytest-check-hook/nix-support/setup-hook: line 23:   672 Segmentation fault         (core dumped) /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.langchain-community
<pre>ERROR tests/unit_tests/callbacks/test_callback_manager.py
ERROR tests/unit_tests/callbacks/tracers/test_comet.py
ERROR tests/unit_tests/chains/test_api.py
ERROR tests/unit_tests/chains/test_graph_qa.py
ERROR tests/unit_tests/chains/test_llm.py
ERROR tests/unit_tests/chains/test_natbot.py
ERROR tests/unit_tests/chains/test_pebblo_retrieval.py
ERROR tests/unit_tests/chat_models/test_cloudflare_workersai.py
ERROR tests/unit_tests/chat_models/test_mlflow.py
ERROR tests/unit_tests/evaluation/test_loading.py
ERROR tests/unit_tests/load/test_dump.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cohere_rerank.py
ERROR tests/unit_tests/retrievers/document_compressors/test_cross_encoder_reranker.py
ERROR tests/unit_tests/retrievers/test_ensemble.py
ERROR tests/unit_tests/retrievers/test_web_research.py
ERROR tests/unit_tests/storage/test_sql.py
ERROR tests/unit_tests/test_cache.py
ERROR tests/unit_tests/utilities/test_openapi.py
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
================ 1 deselected, 19 warnings, 21 errors in 8.69s =================</pre>

python313Packages.langchain-mongodb
<pre>ImportError while importing test module &#x27;/build/source/libs/partners/mongodb/tests/unit_tests/test_chat_message_histories.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/unit_tests/test_chat_message_histories.py:3: in &lt;module&gt;
    from langchain.memory import ConversationBufferMemory  # type: ignore[import-not-found]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named &#x27;langchain.memory&#x27;
=============================== warnings summary ===============================
langchain_mongodb/utils.py:90
  /build/source/libs/partners/mongodb/langchain_mongodb/utils.py:90: SyntaxWarning: invalid escape sequence &#x27;\ &#x27;
    MMR = argmax_{D_i ∈ R \ S} [λ * Sim(D_i, Q) - (1 - λ) * max_{D_j ∈ S} Sim(D_i, D_j)]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/unit_tests/test_chat_message_histories.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.44s ==========================</pre>

python313Packages.mmengine
<pre>  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, markupsafe._speedups, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, regex._regex, PIL._imaging, lmdb.cpython, kiwisolver._cext, google._upb._message, psutil._psutil_linux (total: 34)
/nix/store/h6ka4kfxa3z9vdwjwj0ncjfihygghl67-pytest-check-hook/nix-support/setup-hook: line 23:   672 Segmentation fault         (core dumped) /nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 60 packages failed to build:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 60 packages failed to build:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
