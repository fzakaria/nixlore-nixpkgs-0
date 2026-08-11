From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 15:21:10 +0000
Message-ID: <551032.rc3759269415@nixpkgs.nixlore.dev>
In-Reply-To: <551032.patch.13615fe56f77@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev> <551032.patch.13615fe56f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#discussion_r3759269415
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
> @@ -52,6 +52,11 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "array_api_compat" ];
>  
> +  # Otherwise, cupy will try to write in $HOME (/homeless-shelter)
> +  preCheck = ''
> +    export CUPY_CACHE_DIR=$(mktemp -d)
> +  '';

Why not include `writableTmpDirAsHomeHook` in `nativeCheckInputs` instead?
