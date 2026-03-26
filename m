From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Thu, 26 Mar 2026 16:11:37 +0000
Message-ID: <503253.rc2996099466@nixpkgs.nixlore.dev>
In-Reply-To: <503253.rc2985772615@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev> <503253.rc2985772615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#discussion_r2996099466
X-GitHub-Login: azban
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

That's fine with me, I'm still curious how to do this in a separate commit like @yzhou216 suggested.
