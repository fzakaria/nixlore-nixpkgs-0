From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-core: 1.0.7 -> 1.1.0; python3Packages.langchain-tests: 1.0.1 -> 1.0.2; python3Packages.anthropic: 0.71.0 -> 0.75.0; python3Packages.langchain-anthropic: 1.0.0 -> 1.2.0
Date: Wed, 26 Nov 2025 20:44:19 +0000
Message-ID: <464062.rc2566442498@nixpkgs.nixlore.dev>
In-Reply-To: <464062.rc2564270345@nixpkgs.nixlore.dev>
References: <464062@nixpkgs.nixlore.dev> <464062.rc2564270345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464062#discussion_r2566442498
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
> @@ -43,21 +43,28 @@ buildPythonPackage rec {
> [...]
> +    "test_replaces_tool_with_claude_descriptor"
> +  ];
> +
>    disabledTestPaths = [
> -    "tests/integration_tests"
> +    # TypeError from Pydantic
> +    # https://github.com/langchain-ai/langchain/issues/34069
> +    "tests/unit_tests/test_standard.py::TestAnthropicStandard::test_with_structured_output[PersonB] "

I was able to remove this because the upstream issue was resolved. Adding `python3Packages.langchain-tests @ 1.0.2` to pick up the fix.
