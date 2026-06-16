From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopxd2: 3.2.2 -> 3.2.3
Date: Tue, 16 Jun 2026 23:08:24 +0000
Message-ID: <532063.rc3424544045@nixpkgs.nixlore.dev>
In-Reply-To: <532063.rc3423196596@nixpkgs.nixlore.dev>
References: <532063@nixpkgs.nixlore.dev> <532063.rc3423196596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532063#discussion_r3424544045
X-GitHub-Login: NickCao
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

Try also set `__structuredAttrs = true;`
