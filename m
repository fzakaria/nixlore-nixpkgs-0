From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Fri, 03 Apr 2026 07:39:31 +0000
Message-ID: <505253.rc3031838940@nixpkgs.nixlore.dev>
In-Reply-To: <505253.patch.3765ced69cdc@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev> <505253.patch.3765ced69cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#discussion_r3031838940
X-GitHub-Login: autra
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

I can't reproduce that on my machine: qgis starts fine when compiled without this addition. It looks like something specific to your setup or to gnome maybe? Do you have the env variable set elsewhere?

I think it'll be better to fix it differently, because this would break support for user provided QT_STYLE_OVERRIDE, if I'm not mistaken.

Also, I can't reproduce the segfault, even when starting it with QT_STYLE_OVERRIDE=Breeze.
