From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.angr: unbreak and fix dependencies
Date: Mon, 12 Oct 2026 12:48:58 +0000
Message-ID: <573135.rc4248178858@nixpkgs.nixlore.dev>
In-Reply-To: <573135.patch.0e648073c8ba@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev> <573135.patch.0e648073c8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135#discussion_r4248178858
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -1,103 +1,150 @@
> [...]
> +    rustPlatform.cargoSetupHook
> +    setuptools-rust
> +    cargo
> +    rustc
> +    z3-solver
>    ];
>  
> +  postPatch = ''

you've added `  pythonRelaxDeps = true;`, is it necessary to add this patch on top of that ?
