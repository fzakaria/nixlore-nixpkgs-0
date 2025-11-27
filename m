From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: 5.38.2 -> 5.49.1
Date: Thu, 27 Nov 2025 18:00:15 +0000
Message-ID: <462866.rc2569674561@nixpkgs.nixlore.dev>
In-Reply-To: <462866.patch.defcf8cb9cb4@nixpkgs.nixlore.dev>
References: <462866@nixpkgs.nixlore.dev> <462866.patch.defcf8cb9cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462866#discussion_r2569674561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -179,16 +179,17 @@ buildPythonPackage rec {
>    ++ optional-dependencies.oauth
>    ++ pydantic.optional-dependencies.email;
> 
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace-fail 'pillow>=8.0,<12.0' 'pillow>=8.0' \
> +      --replace-fail 'gradio_client==1.13.3' 'gradio_client'

Is there an upstream issue about the missing gradio_client tags?
