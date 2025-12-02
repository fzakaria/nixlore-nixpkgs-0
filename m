From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.gensim: 4.3.3 -> 4.4.0, python3Packages.cltk: 1.5.0 -> 2.0.4
Date: Tue, 02 Dec 2025 15:53:29 +0000
Message-ID: <462893.rc2581800519@nixpkgs.nixlore.dev>
In-Reply-To: <462893.patch.91c9e8b5aa23@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev> <462893.patch.91c9e8b5aa23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893#discussion_r2581800519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
> @@ -43,19 +41,32 @@ buildPythonPackage rec {
> [...]
>      pyemd
>      pytestCheckHook
> +    testfixtures
>    ];
>  
> -  pythonRelaxDeps = [
> -    "scipy"
> +  # Build Cython extensions, required during checkPhase

Use `rm -r gensim` in preCheck instead.
