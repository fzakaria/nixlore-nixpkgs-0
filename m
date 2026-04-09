From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Thu, 09 Apr 2026 08:53:01 +0000
Message-ID: <505253.rc3056603418@nixpkgs.nixlore.dev>
In-Reply-To: <505253.rc3031838940@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev> <505253.rc3031838940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#discussion_r3056603418
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -31,16 +31,33 @@ symlinkJoin {
> [...]
>  
> -  # extend to add to the python environment of QGIS without rebuilding QGIS application.
> +  # Extend to add to the python environment of QGIS without rebuilding QGIS application.
>    pythonInputs = qgis-unwrapped.pythonBuildInputs ++ (extraPythonPackages qgis-unwrapped.py.pkgs);
>  
> +  # When no QT_STYLE_OVERRIDE is set, QGIS fails with
> +  # Warning: QApplication: invalid style override 'Breeze' passed, ignoring it.
> +  # Job 1, './result/bin/qgis' terminated by signal SIGSEGV (Address boundary error)

It is not a good fix indeed, but without it qgis fails on my machine. Will try with 4.0.1.
