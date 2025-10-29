From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Wed, 29 Oct 2025 04:19:43 +0000
Message-ID: <455030.rc2471682908@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469026327@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469026327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2471682908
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

https://github.com/NixOS/nixpkgs/issues/379898 and its discussion explains why `nix-update-script` doesn't work for these files.
