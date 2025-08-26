From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.llama-cpp-python: allow to unvendorize llama-cpp
Date: Tue, 26 Aug 2025 21:41:50 +0000
Message-ID: <436070.rc2302205379@nixpkgs.nixlore.dev>
In-Reply-To: <436070.patch.d0c7e3065cfe@nixpkgs.nixlore.dev>
References: <436070@nixpkgs.nixlore.dev> <436070.patch.d0c7e3065cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436070#discussion_r2302205379
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -50,7 +51,13 @@ buildPythonPackage rec {
> [...]
>      fetchSubmodules = true;
>    };
> -  # src = /home/gaetan/llama-cpp-python;
> +
> +  postPatch = lib.optionalString (llama-cpp != null) ''
> +    for module in _ggml llama_cpp llava_cpp mtmd_cpp; do
> +      substituteInPlace llama_cpp/$module.py \
> +        --replace-fail '_base_path = pathlib.Path(os.path.abspath(os.path.dirname(__file__)))' '_base_path = pathlib.Path("${llama-cpp'}")'

TODO: try if a symlink would do
