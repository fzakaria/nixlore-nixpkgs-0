From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.llama-index-core: bundle punkt_tab and tiktoken encodings
Date: Wed, 04 Nov 2026 15:40:00 +0000
Message-ID: <579724.rc4469673356@nixpkgs.nixlore.dev>
In-Reply-To: <579724.patch.163c44838f34@nixpkgs.nixlore.dev>
References: <579724@nixpkgs.nixlore.dev> <579724.patch.163c44838f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579724#discussion_r4469673356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
> @@ -80,85 +81,90 @@ buildPythonPackage (finalAttrs: {
> [...]
>      pytest-mock
>      pytestCheckHook
>    ];
>  
> +  # get_tokenizer only sets the cache for its own call; pool workers and tests
> +  # calling tiktoken directly would download.
> +  preCheck = ''
> +    export TIKTOKEN_CACHE_DIR=$PWD/llama_index/core/_static/tiktoken_cache

Does this not break when another encoder such as o200k_base or gpt2 is used?
