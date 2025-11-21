From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 12:32:04 +0000
Message-ID: <461021.rc2549618216@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.59ae77c9e1a3@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.59ae77c9e1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2549618216
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
> @@ -64,20 +78,25 @@ buildPythonPackage rec {
>  
>    enabledTestPaths = [ "tests/unit_tests" ];
>  
> +  disabledTestPaths = [
> +    # Expects a MongoDB cluster and are very slow
> +    "tests/unit_tests/test_index.py"

They actually expect that there is _no_ MongoDB server available. Basically they all just wait for a timeout. I think it's fine to disable them.

https://github.com/langchain-ai/langchain-mongodb/blob/libs/langchain-mongodb/v0.8.0/libs/langchain-mongodb/tests/unit_tests/test_index.py
