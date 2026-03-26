From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Thu, 26 Mar 2026 08:31:22 +0000
Message-ID: <503253.rc2993245147@nixpkgs.nixlore.dev>
In-Reply-To: <503253.rc2985772615@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev> <503253.rc2985772615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#discussion_r2993245147
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -40,9 +58,9 @@ python3Packages.buildPythonApplication rec {
>        --replace-fail 'cps = "calibreweb:main"' 'calibre-web = "calibreweb:main"'
>    '';
>  
> -  build-system = [ python3Packages.setuptools ];
> +  build-system = with py.pkgs; [ setuptools ];

I think it's better to use `py.pkgs.setuptools`, `with` should be avoided, even more for a single entry ;
