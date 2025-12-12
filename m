From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.executorch: add aarch64-linux support
Date: Fri, 12 Dec 2025 21:55:56 +0000
Message-ID: <470119.rc2615681014@nixpkgs.nixlore.dev>
In-Reply-To: <470119.patch.7200494227e8@nixpkgs.nixlore.dev>
References: <470119@nixpkgs.nixlore.dev> <470119.patch.7200494227e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470119#discussion_r2615681014
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
> @@ -163,6 +180,14 @@ buildPythonPackage rec {
>  
>      # Try to download models from HuggingFace hub
>      "extension/llm/tokenizers/test/test_hf_tokenizer.py"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    # Fatal Python error: Segmentation fault

If it's not working at all, may as well disable KleidiAI....
