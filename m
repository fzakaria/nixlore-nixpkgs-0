From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-execute-time:build from github source, fix build system
Date: Tue, 19 May 2026 22:00:46 +0000
Message-ID: <519888.rc3269905942@nixpkgs.nixlore.dev>
In-Reply-To: <519888.rc3244553341@nixpkgs.nixlore.dev>
References: <519888@nixpkgs.nixlore.dev> <519888.rc3244553341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519888#discussion_r3269905942
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
> @@ -11,26 +22,43 @@ buildPythonPackage rec {
> [...]
>  
> -  # jupyterlab is required to build from source but we use the pre-build package
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail '"jupyterlab~=4.0.0"' ""
> +      --replace-fail "jupyterlab~=4.0.0" "jupyterlab"
> +    substituteInPlace pyproject.toml package.json \
> +      --replace-fail 'jlpm' 'yarn'

no worries! we're all volunteers, there is no requirement for a timely response :smile: Hope you get well soon!
