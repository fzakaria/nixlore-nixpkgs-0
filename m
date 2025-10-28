From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 18:05:25 +0000
Message-ID: <455030.rc2470565598@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469056590@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469056590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2470565598
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +    # pydantic.errors.PydanticUserError: `ConversationSummaryBufferMemory` is not fully defined; you should define `BaseCache`, then call `ConversationSummaryBufferMemory.model_rebuild()`.
> +    "tests/unit_tests/chains/test_summary_buffer_memory.py"
> +    "tests/unit_tests/output_parsers/test_fix.py"
> +    "tests/unit_tests/chains/test_llm_checker.py"
> +    # TypeError: Can't instantiate abstract class RunnableSerializable[RetryOutputParserRetryChainInput, str] without an implementation for abstract method 'invoke'
> +    "tests/unit_tests/output_parsers/test_retry.py"
> +    # pydantic.errors.PydanticUserError: `LLMSummarizationCheckerChain` is not fully defined; you should define `BaseCache`, then call `LLMSummarizationCheckerChain.model_rebuild()`.
> +    "tests/unit_tests/chains/test_llm_summarization_checker.py"

They had been, and the bug was closed as fixed after some developer effort. But they also shifted all their efforts to the 1.0 release (this is pre-1.0, now called "classic") and some lingering bugs remain.

In fact, while writing the bug report, I see this is still a work in progress and not designated for release. So I'll raise the appropriate issues with them and delete this commit.
