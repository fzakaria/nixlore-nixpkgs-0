From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Tue, 02 Sep 2025 17:33:49 +0000
Message-ID: <438551.rc2316742650@nixpkgs.nixlore.dev>
In-Reply-To: <438551.patch.3f31d64ddf68@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev> <438551.patch.3f31d64ddf68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#discussion_r2316742650
X-GitHub-Login: dotlambda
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

Why not
```suggestion
    ln -s ${models} rapidocr_onnxruntime/models
```
and remove `mkdir`?
