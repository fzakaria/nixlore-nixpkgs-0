From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 17:05:00 +0000
Message-ID: <461021.rc2550429444@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549618216@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549618216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550429444
X-GitHub-Login: sarahec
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

They all fail with connection errors.
