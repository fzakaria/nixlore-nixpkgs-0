From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 05 May 2026 16:33:58 +0000
Message-ID: <515744.rc3190066684@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3187585561@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3187585561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3190066684
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +      torchvision
> +      tqdm
> +      transformers
> +      yarl
> +    ]
> +  );
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {

Done in a0ba005a191e0cdabbf409bde47d73c717b40fa4. `comfyui` now uses `python3Packages.buildPythonApplication` with `pyproject = false`; I kept the explicit binary wrapper and disabled the automatic Python wrapper pass with `dontWrapPythonPrograms = true` because this package already wraps the selected Python env around `main.py`.
