From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 10:49:45 +0000
Message-ID: <455030.rc2469026327@nixpkgs.nixlore.dev>
In-Reply-To: <455030.patch.2ad4864f83d5@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.patch.2ad4864f83d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2469026327
X-GitHub-Login: Pandapip1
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

Is there a reason `gitUpdater` is used here instead of `nix-update-script`, which IIUC is preferred?
