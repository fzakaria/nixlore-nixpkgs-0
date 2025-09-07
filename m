From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_{16,17}: fix build
Date: Sun, 07 Sep 2025 01:25:07 +0000
Message-ID: <440320.rc2328430073@nixpkgs.nixlore.dev>
In-Reply-To: <440320.patch.87f48c0d0930@nixpkgs.nixlore.dev>
References: <440320@nixpkgs.nixlore.dev> <440320.patch.87f48c0d0930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440320#discussion_r2328430073
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -50,21 +51,17 @@ buildPythonPackage rec {
> [...]
> +    sed -r -i -e 's/'"$SETUPTOOLS_PATTERN"'/"setuptools"/w /dev/stdout' \
> +      -e 's/'"$WHEEL_PATTERN"'/"wheel"/w /dev/stdout' pyproject.toml
>    '';
> 
>    nativeBuildInputs = [
>      installShellFiles
>      docutils
> +    coreutils

why is this dependency needed?
