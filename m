From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 19:48:26 +0000
Message-ID: <455030.rc2470850934@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469024564@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469024564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2470850934
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
> @@ -111,47 +113,20 @@ buildPythonPackage rec {
> [...]
> -    "tests/unit_tests/chains/test_llm_checker.py"
> -    # TypeError: Can't instantiate abstract class RunnableSerializable[RetryOutputParserRetryChainInput, str] without an implementation for abstract method 'invoke'
> -    "tests/unit_tests/output_parsers/test_retry.py"
> -    # pydantic.errors.PydanticUserError: `LLMSummarizationCheckerChain` is not fully defined; you should define `BaseCache`, then call `LLMSummarizationCheckerChain.model_rebuild()`.
> -    "tests/unit_tests/chains/test_llm_summarization_checker.py"
> +    # Their configuration tests don't place nicely with nixpkgs
> +    "tests/unit_tests/test_pytest_config.py"
> +    # Need to be run as passthru tests (depend on shell access)

It wasn't a passthru problem, it was a sandbox one. These tests all pass with `sandbox=false`. I've disabled the three specific test cases. (There's no clear way to passthru test these directly, but I'll explore some ideas for the future.)
