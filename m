From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 1.3.2 -> 1.4.6
Date: Sun, 14 Jun 2026 18:00:29 +0000
Message-ID: <509447.c4702579170@nixpkgs.nixlore.dev>
In-Reply-To: <509447@nixpkgs.nixlore.dev>
References: <509447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509447#issuecomment-4702579170
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509447`
Commit: `df47af94b3d54cbc3842f9ca14b679ad5f74e536`

---
### `x86_64-linux`

  :x: 61 packages failed to build:

- mlflow-server
- open-webui
- python313Packages.daft
- python313Packages.databricks-sdk
- python313Packages.executorch
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-chroma
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-fireworks
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.langchain-huggingface
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-tests
- python313Packages.langchain-xai
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.torchtune
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-fireworks
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

  :white_check_mark: 22 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- python313Packages.great-tables
- python313Packages.langchain-core
- python313Packages.langchain-text-splitters
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.shiny
- python314Packages.great-tables
- python314Packages.langchain-core
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.shiny

---

Error logs: `x86_64-linux`

python313Packages.langchain-huggingface
<pre>        with (
            patch(
                &quot;langchain_huggingface.chat_models.huggingface.convert_to_openai_tool&quot;,
                side_effect=lambda x: x,
            ),
            patch(&quot;langchain_core.runnables.base.Runnable.bind&quot;) as mock_super_bind,
        ):
            chat_hugging_face.bind_tools(tools, tool_choice=&quot;auto&quot;)
&gt;           mock_super_bind.assert_called_once()
E           AssertionError: Expected &#x27;bind&#x27; to have been called once. Called 0 times.

tests/unit_tests/test_chat_models.py:219: AssertionError
============================= slowest 5 durations ==============================
1.52s call     tests/unit_tests/test_huggingface_pipeline.py::test_initialization_with_pipeline
0.05s call     tests/unit_tests/test_huggingface_endpoint.py::test_local_endpoint_does_not_pass_api_key

(3 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_bind_tools - AssertionError: Expected &#x27;bind&#x27; to have been called once. Called 0 times.
================== 1 failed, 37 passed, 1 deselected in 3.63s ==================</pre>

python313Packages.langchain-tests
<pre>                return pydantic_extra[item]
            else:
                if hasattr(self.__class__, item):
                    return super().__getattribute__(item)  # Raises AttributeError if appropriate
                else:
                    # this is the current error
&gt;                   raise AttributeError(f&#x27;{type(self).__name__!r} object has no attribute {item!r}&#x27;)
E                   AttributeError: &#x27;ChatParrotLink&#x27; object has no attribute &#x27;astream_v2&#x27;. Did you mean: &#x27;astream&#x27;?

/nix/store/jb8shx0d32kbiqkw557hp2d94yyk01kk-python3.13-pydantic-2.12.5/lib/python3.13/site-packages/pydantic/main.py:1026: AttributeError
============================= slowest 5 durations ==============================
0.01s call     tests/unit_tests/test_basic_retriever.py::TestParrotRetrieverIntegration::test_k_constructor_param
0.00s call     tests/unit_tests/test_embeddings.py::TestFakeEmbeddingsIntegration::test_embed_query
0.00s teardown tests/unit_tests/test_in_memory_vectorstore.py::TestWithoutGetByIdVectorStore::test_get_by_ids_fails
0.00s setup    tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_structured_few_shot_examples
0.00s setup    tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_tool_message_histories_string_content
=========================== short test summary info ============================
FAILED tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_stream_v2 - AttributeError: &#x27;ChatParrotLink&#x27; object has no attribute &#x27;stream_v2&#x27;. Did you mean: &#x27;stream&#x27;?
FAILED tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_astream_v2 - AttributeError: &#x27;ChatParrotLink&#x27; object has no attribute &#x27;astream_v2&#x27;. Did you mean: &#x27;astream&#x27;?
====== 2 failed, 145 passed, 41 skipped, 2 deselected, 1 xpassed in 0.79s ======</pre>

python314Packages.langchain-huggingface
<pre>        ):
            chat_hugging_face.bind_tools(tools, tool_choice=&quot;auto&quot;)
&gt;           mock_super_bind.assert_called_once()
E           AssertionError: Expected &#x27;bind&#x27; to have been called once. Called 0 times.

tests/unit_tests/test_chat_models.py:219: AssertionError
=============================== warnings summary ===============================
../../../../../nix/store/3d4mck202imrmm2c6wknf6kzn07h3c54-python3.14-langchain-core-1.4.6/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41
  /nix/store/3d4mck202imrmm2c6wknf6kzn07h3c54-python3.14-langchain-core-1.4.6/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1 import BaseModel as BaseModelV1

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 5 durations ==============================
1.41s call     tests/unit_tests/test_huggingface_pipeline.py::test_initialization_with_pipeline
0.05s call     tests/unit_tests/test_huggingface_endpoint.py::test_local_endpoint_does_not_pass_api_key

(3 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_bind_tools - AssertionError: Expected &#x27;bind&#x27; to have been called once. Called 0 times.
============ 1 failed, 37 passed, 1 deselected, 1 warning in 3.49s =============</pre>

python314Packages.langchain-tests
<pre>&gt;                   raise AttributeError(f&#x27;{type(self).__name__!r} object has no attribute {item!r}&#x27;)
E                   AttributeError: &#x27;ChatParrotLink&#x27; object has no attribute &#x27;astream_v2&#x27;. Did you mean: &#x27;astream&#x27;?

/nix/store/mn0iy2gpd2ssw65zfw17fm5d9625vcnd-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/main.py:1026: AttributeError
=============================== warnings summary ===============================
../../../../nix/store/3d4mck202imrmm2c6wknf6kzn07h3c54-python3.14-langchain-core-1.4.6/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41
  /nix/store/3d4mck202imrmm2c6wknf6kzn07h3c54-python3.14-langchain-core-1.4.6/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1 import BaseModel as BaseModelV1

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 5 durations ==============================
0.01s call     tests/unit_tests/test_basic_retriever.py::TestParrotRetrieverIntegration::test_k_constructor_param
0.00s call     tests/unit_tests/test_embeddings.py::TestFakeEmbeddingsIntegration::test_embed_query
0.00s teardown tests/unit_tests/test_in_memory_vectorstore.py::TestWithoutGetByIdVectorStore::test_get_by_ids_fails
0.00s setup    tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_tool_message_error_status
0.00s setup    tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_tool_message_histories_string_content
=========================== short test summary info ============================
FAILED tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_stream_v2 - AttributeError: &#x27;ChatParrotLink&#x27; object has no attribute &#x27;stream_v2&#x27;. Did you mean: &#x27;stream&#x27;?
FAILED tests/unit_tests/test_custom_chat_model.py::TestChatParrotLinkIntegration::test_astream_v2 - AttributeError: &#x27;ChatParrotLink&#x27; object has no attribute &#x27;astream_v2&#x27;. Did you mean: &#x27;astream&#x27;?
= 2 failed, 145 passed, 41 skipped, 2 deselected, 1 xpassed, 1 warning in 0.81s =</pre>
