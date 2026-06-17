From: "Biswa96" <Biswa96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopxd2: 3.2.2 -> 3.2.3
Date: Wed, 17 Jun 2026 07:36:08 +0000
Message-ID: <532063.rc3426387519@nixpkgs.nixlore.dev>
In-Reply-To: <532063.rc3423196596@nixpkgs.nixlore.dev>
References: <532063@nixpkgs.nixlore.dev> <532063.rc3423196596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532063#discussion_r3426387519
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopxd2/default.nix b/pkgs/development/python-modules/autopxd2/default.nix
> @@ -34,6 +34,12 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # real_headers tests download headers at runtime
> +  # libclang tests need clang2 python module
> +  checkPhase = ''
> +    pytest -m 'not real_headers and not libclang'
> +  '';

Thanks. That worked.
