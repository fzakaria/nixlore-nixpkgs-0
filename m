From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.md-toc: add atheris
Date: Wed, 06 May 2026 19:36:21 +0000
Message-ID: <509412.rc3196976512@nixpkgs.nixlore.dev>
In-Reply-To: <509412.patch.d383aa090ec8@nixpkgs.nixlore.dev>
References: <509412@nixpkgs.nixlore.dev> <509412.patch.d383aa090ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509412#discussion_r3196976512
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/md-toc/default.nix b/pkgs/development/python-modules/md-toc/default.nix
> @@ -8,21 +9,24 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [ fpyutils ];
> +  dependencies = [
> +    atheris

`atheris` is only required for tests, it would be better to put this in `nativeCheckInputs`.
