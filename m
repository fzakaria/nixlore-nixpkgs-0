From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smolagents: temporary fix for transformers compat
Date: Mon, 28 Jul 2025 23:22:37 +0000
Message-ID: <429115.rc2238018554@nixpkgs.nixlore.dev>
In-Reply-To: <429115.patch.e362bff9a354@nixpkgs.nixlore.dev>
References: <429115@nixpkgs.nixlore.dev> <429115.patch.e362bff9a354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429115#discussion_r2238018554
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
> @@ -62,6 +62,15 @@ buildPythonPackage rec {
> [...]
>  
> +  # TODO: remove at the next release
> +  # ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils'
> +  # Caused by: https://github.com/huggingface/transformers/commit/1ecd52e50a31e7c344c32564e0484d7e9a0f2256
> +  # Fixed in: https://github.com/huggingface/smolagents/pull/1625
> +  postPatch = ''
> +    substituteInPlace tests/test_types.py \
> +      --replace-fail "require_soundfile" "require_torchcodec"

What's `require_torchcodec`? Just some random dummy function to take it's place?
