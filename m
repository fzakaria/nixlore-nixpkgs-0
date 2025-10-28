From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 11:01:43 +0000
Message-ID: <455030.rc2469070678@nixpkgs.nixlore.dev>
In-Reply-To: <455030.r3388053500@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.r3388053500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2469070678
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +    "tests/unit_tests/chains/test_llm_summarization_checker.py"
> +  ];
> +
> +  pythonImportsCheck = [ "langchain_classic" ];
> +
> +  passthru = {
> +    skipBulkUpdate = true;
> +    updateScript = gitUpdater {

Again, is there a reason `gitUpdater` is used instead of `nix-update-script { extraArgs = [ "--version-regex 'langchain==(.*)'" ]; }`?
