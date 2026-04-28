From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: 1.2.6 -> 1.3.0
Date: Tue, 28 Apr 2026 15:10:42 +0000
Message-ID: <510271.rc3155186331@nixpkgs.nixlore.dev>
In-Reply-To: <510271.rc3155089881@nixpkgs.nixlore.dev>
References: <510271@nixpkgs.nixlore.dev> <510271.rc3155089881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510271#discussion_r3155186331
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -214,15 +223,18 @@ python3Packages.buildPythonApplication rec {
> [...]
>          --prefix PYTHONPATH : "${pythonPath}:$out/lib/${pname}/src/backend/InvenTree" \
> -        --set INVENTREE_COMMIT_HASH abcdef \
> -        --set INVENTREE_COMMIT_DATE 1970-01-01
> +        --set INVENTREE_COMMIT_HASH $INVENTREE_COMMIT_HASH \
> +        --set INVENTREE_COMMIT_DATE $INVENTREE_COMMIT_DATE
>  
>        makeWrapper ${lib.getExe python3Packages.gunicorn} $out/bin/gunicorn \
>          --prefix PYTHONPATH : "${pythonPath}:$out/${python3.sitePackages}":"${pythonPath}:$out/lib/${pname}/src/backend/InvenTree" \

I've replaced **all instances** of `${pname}` with `inventree` now (I'm guessing there was no logic to the specific ones you choose?). Is there any specific reasoning to do this, except for form/style?
