From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyudev: modernize and migrate to pyproject
Date: Fri, 22 May 2026 22:40:59 +0000
Message-ID: <523007.rc3291499147@nixpkgs.nixlore.dev>
In-Reply-To: <523007.patch.9e3c2da29cdd@nixpkgs.nixlore.dev>
References: <523007@nixpkgs.nixlore.dev> <523007.patch.9e3c2da29cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523007#discussion_r3291499147
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyudev/default.nix b/pkgs/development/python-modules/pyudev/default.nix
> @@ -26,13 +27,14 @@ buildPythonPackage rec {
> [...]
>  
> +  build-system = [ setuptools ];
>    nativeCheckInputs = [
>      pytest
>      mock
>      hypothesis
>      docutils
>    ];

A bit of a nit, but having `nativeCheckInputs` between `build-system` and `dependencies` feels very weird. Can you move it below `doCheck`?
