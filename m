From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fenics-dolfinx: 0.9.0.post1 -> 0.10.0.post1
Date: Fri, 24 Oct 2025 22:34:38 +0000
Message-ID: <454312.rc2462159256@nixpkgs.nixlore.dev>
In-Reply-To: <454312.patch.a938e2f7ea6c@nixpkgs.nixlore.dev>
References: <454312@nixpkgs.nixlore.dev> <454312.patch.a938e2f7ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454312#discussion_r2462159256
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
> @@ -42,6 +43,11 @@ buildPythonPackage rec {
>      fenics-basix
>    ];
>  
> +  # cffi need propagate gcc/clang to python-env
> +  propagatedBuildInputs = [
> +    (toPythonModule python.stdenv.cc)
> +  ];

What's this about? Why do other packages using cffi not need this?
