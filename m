From: "sdaqo" <sdaqo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.llama-index-llms-openai: fix build
Date: Sun, 16 Nov 2025 10:22:05 +0000
Message-ID: <462083.rc2531804740@nixpkgs.nixlore.dev>
In-Reply-To: <462083.rc2531798566@nixpkgs.nixlore.dev>
References: <462083@nixpkgs.nixlore.dev> <462083.rc2531798566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462083#discussion_r2531804740
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
> @@ -38,6 +38,10 @@ buildPythonPackage rec {
> 
>    pythonImportsCheck = [ "llama_index.llms.openai" ];
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail ">=1.81.0,<2" ""
> +  '';

you are right
