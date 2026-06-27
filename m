From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-parse: 5.0.0 -> 6.2.0
Date: Sat, 27 Jun 2026 00:14:37 +0000
Message-ID: <527148.rc3484697258@nixpkgs.nixlore.dev>
In-Reply-To: <527148.patch.41b5ab91f1b0@nixpkgs.nixlore.dev>
References: <527148@nixpkgs.nixlore.dev> <527148.patch.41b5ab91f1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527148#discussion_r3484697258
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -92,18 +97,15 @@ buildPythonPackage rec {
>      "docling_parse"
>    ];
>  
> -  nativeCheckInputs = [
> -    pytestCheckHook
> -  ];
> +  # The tests download a dataset from the Hugging Face at pytest session
> +  # start (tests/conftest.py), which is not possible in the sandbox.

We could use something like `fetchurl` to get the dataset from https://huggingface.co/datasets/docling-project/regression-dataset-for-docling-parse/tree/e7870acf502010bba9de54b93f68a5722d8706f5.
