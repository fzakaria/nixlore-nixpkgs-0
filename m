From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.petl: 1.7.26 -> 1.7.28
Date: Fri, 02 Oct 2026 12:47:45 +0000
Message-ID: <569322.c5952673688@nixpkgs.nixlore.dev>
In-Reply-To: <569322@nixpkgs.nixlore.dev>
References: <569322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569322#issuecomment-5952673688
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran a full x86_64-linux nixpkgs-review on niflheim with local evaluation. Both Daft variants build successfully. Their source builds with checks at the PR head each passed 58,964 tests (2,620 skipped).

The only failures are the two Aider variants, both with `ValueError: VectorStoreSearchError is in litellm but not in aider's exceptions list`. This is pre-existing: a separate build of `aider-chat-with-help` at the immediate parent commit `a1cb63a341c5eb88e5db9f3e38eae20af5f20b8d` (petl 1.7.26) failed the same 25 tests.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569322 --extra-nixpkgs-config '{ allowBroken = false; }'`
Commit: `f84cc75f2124a0285704ad9c422fc825f07b9e7d`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- aider-chat-with-help
- aider-chat-full

  ✅ 54 packages built:

- beancount-ing-diba
- python313Packages.beangulp
- python313Packages.beancount-periodic
- python313Packages.csvw
- fava
- python313Packages.fava
- python313Packages.fava-dashboards
- fava-investor
- python313Packages.fava-portfolio-returns
- python313Packages.fava-investor
- python313Packages.frictionless
- phonemizer
- pandera
- python313Packages.petl
- python313Packages.misaki
- python313Packages.segments
- python313Packages.phonemizer
- python313Packages.sentence-transformers
- python314Packages.beancount-periodic
- python314Packages.beangulp
- python314Packages.csvw
- python314Packages.fava
- python313Packages.daft
- python314Packages.fava-dashboards
- python314Packages.fava-portfolio-returns
- python314Packages.frictionless
- python313Packages.manifest-ml
- python313Packages.langchain-huggingface
- python314Packages.fava-investor
- python314Packages.daft
- python313Packages.pandera
- open-webui
- python314Packages.pandera
- python314Packages.petl
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.misaki
- python314Packages.langchain-huggingface
- python314Packages.kokoro
- python314Packages.manifest-ml
- python313Packages.svgdigitizer
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.svgdigitizer
- paperless-ngx
- python314Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers
- alpaca
- python314Packages.txtai
- vectorcode
- python313Packages.kokoro
- python313Packages.txtai
- python313Packages.llama-index-embeddings-huggingface
- vimPlugins.vectorcode-nvim

---

aider-chat-with-help
<pre>FAILED tests/basic/test_coder.py::TestCoder::test_only_commit_gpt_edited_file - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_deletion - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_utf_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_suggest_shell_commands - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_token_limit_error_handling - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_create_new_file_with_other_file_in_chat - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit_dry_run - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_litellm_exceptions_load - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_exceptions_tuple - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_get_ex_info - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_rate_limit_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_context_window_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_openrouter_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_scripting.py::TestScriptingAPI::test_basic_scripting - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_litellm_exceptions - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_simple_send_attribute_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_wholefile.py::TestWholeFileCoder::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
===== 25 failed, 435 passed, 1 skipped, 14 deselected in 165.12s (0:02:45) =====</pre>

aider-chat-full
<pre>FAILED tests/basic/test_coder.py::TestCoder::test_only_commit_gpt_edited_file - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_deletion - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_utf_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_suggest_shell_commands - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_token_limit_error_handling - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_create_new_file_with_other_file_in_chat - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit_dry_run - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_litellm_exceptions_load - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_exceptions_tuple - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_get_ex_info - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_rate_limit_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_context_window_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_openrouter_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_scripting.py::TestScriptingAPI::test_basic_scripting - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_litellm_exceptions - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_simple_send_attribute_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_wholefile.py::TestWholeFileCoder::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
===== 25 failed, 435 passed, 1 skipped, 14 deselected in 168.32s (0:02:48) =====</pre>
