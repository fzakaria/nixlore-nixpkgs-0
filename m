From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: 5.38.2 -> 5.49.1
Date: Sat, 22 Nov 2025 22:22:11 +0000
Message-ID: <462866.rc2553382800@nixpkgs.nixlore.dev>
In-Reply-To: <462866.rc2553368517@nixpkgs.nixlore.dev>
References: <462866@nixpkgs.nixlore.dev> <462866.rc2553368517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462866#discussion_r2553382800
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -179,16 +179,17 @@ buildPythonPackage rec {
> [...]
>    ++ pydantic.optional-dependencies.email;
> 
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace-fail 'pillow>=8.0,<12.0' 'pillow>=8.0' \
> +      --replace-fail 'gradio_client==1.13.3' 'gradio_client'
> +  '';
> +

No, but I'm not sure if `pythonRelaxDeps` is a good choice.  I'm not familiar with the python support in Nixpkgs.  I use `substituteInPlace` with `--replace-fail` since whenever the upstream updates, the string substitution would automatically fail.  Does `pythonRelaxDeps` do the same?
