From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 22:59:39 +0000
Message-ID: <487341.rc2771512775@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.a490983ea86b@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.a490983ea86b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771512775
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -38,9 +45,22 @@ buildPythonPackage rec {
> [...]
> +      revert = true;
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail '"pyxdia~=0.1",' "" \
> +                                     --replace-fail 'arpy==1.1.1' 'arpy>=1.1.1'
> +  '';

Any change that we can replace this with `pythonRelaxDeps`?
