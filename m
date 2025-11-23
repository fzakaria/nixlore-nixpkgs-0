From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: 5.38.2 -> 5.49.1
Date: Sun, 23 Nov 2025 15:47:04 +0000
Message-ID: <462866.rc2554165290@nixpkgs.nixlore.dev>
In-Reply-To: <462866.rc2553368517@nixpkgs.nixlore.dev>
References: <462866@nixpkgs.nixlore.dev> <462866.rc2553368517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462866#discussion_r2554165290
X-GitHub-Login: GaetanLepage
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

`pythonRelaxDeps` is the "recommended" way. However, I agree with you about its unfortunate behavior of silently failing when the override is not relevant anymore.
I would go for it nonetheless to keep consistency with the rest of the python ecosystem. I usually try to remove them when I update a package to a new version.
