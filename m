From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 10:52:22 +0000
Message-ID: <455030.rc2469036293@nixpkgs.nixlore.dev>
In-Reply-To: <455030.r3388053500@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.r3388053500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2469036293
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
> @@ -64,6 +73,13 @@ buildPythonPackage rec {
>  
>    enabledTestPaths = [ "tests/unit_tests" ];
>  
> +  disabledTestPaths = [
> +    # ModuleNotFoundError: No module named 'langchain.retrievers'
> +    # Likely indicates an incompatibility with langchain 1.0

Has this been manually tested to make sure it works? That kind of error seems unlikely to resolve itself by moving outside of the nix build environment.

If it hasn't been tested and proves itself to not work, I'd suggest submitting an issue upstream and linking to it.
