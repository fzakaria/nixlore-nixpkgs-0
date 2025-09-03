From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Wed, 03 Sep 2025 03:33:26 +0000
Message-ID: <438551.rc2317668322@nixpkgs.nixlore.dev>
In-Reply-To: <438551.rc2316742650@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev> <438551.rc2316742650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#discussion_r2317668322
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -64,51 +63,62 @@ buildPythonPackage {
> [...]
>  
>    postPatch = ''
> -    mkdir -p rapidocr/models
> +    mv setup_onnxruntime.py setup.py
> +    mkdir -p rapidocr_onnxruntime/models
>  
> -    ln -s ${models}/* rapidocr/models
> +    ln -s ${models}/* rapidocr_onnxruntime/models

Because `rapidocr_onnxruntime/models` exists even without `mkdir` due to `rapidocr_onnxruntime/models/.gitkeep`.

I remove the `mkdir`.
