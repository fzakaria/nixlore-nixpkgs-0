From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 17:41:45 +0000
Message-ID: <455030.rc2470476792@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469026327@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469026327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2470476792
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
> @@ -111,47 +113,20 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "langchain" ];
>  
> -  passthru.updateScript = gitUpdater {
> -    rev-prefix = "langchain==";
> +  passthru = {
> +    skipBulkUpdate = true;
> +    updateScript = gitUpdater {

`nix-update-script` has a hard time with monorepos. It looks at a narrow set of recent commits, and regularly fails to find the update you need. (see also: how many monorepos had to be excluded from the python bulk updater script). `gitUpdater` looks at all of the tags and lets you filter them; it has a much higher success rate.

I only use `gitUpdater` with 1) monorepos and 2) that update a large number of components.
