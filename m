From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Fri, 10 Apr 2026 05:49:34 +0000
Message-ID: <505253.rc3062355803@nixpkgs.nixlore.dev>
In-Reply-To: <505253.rc3031838940@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev> <505253.rc3031838940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#discussion_r3062355803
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

I'll remove this patch:
```diff
commit f95262656f165b7d9b1e93ce84865cfd6f25007b
Author: Ivan Mincik <ivan.mincik@gmail.com>
Date:   Tue Mar 31 13:56:04 2026 +0200

    qgis: fix address boundary error during start

    Fix

    ```
    Warning: QApplication: invalid style override 'Breeze' passed, ignoring
    it.
        Available styles: kvantum-dark, kvantum, Breeze, qt5ct-style,
    qt6ct-style, Windows, Fusion

    Job 1, './result/bin/qgis' terminated by signal SIGSEGV (Address
    boundary error)
    ```

    when qgis is launched.

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index dff51be13267..71cdaf39ec84 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -34,6 +34,9 @@ symlinkJoin {
   # Extend to add to the python environment of QGIS without rebuilding QGIS application.
   pythonInputs = qgis-unwrapped.pythonBuildInputs ++ (extraPythonPackages qgis-unwrapped.py.pkgs);

+  # When no QT_STYLE_OVERRIDE is set, QGIS fails with
+  # Warning: QApplication: invalid style override 'Breeze' passed, ignoring it.
+  # Job 1, './result/bin/qgis' terminated by signal SIGSEGV (Address boundary error)
   postBuild = ''
     buildPythonPath "$pythonInputs"

@@ -41,7 +44,8 @@ symlinkJoin {
       wrapProgram $program \
         --prefix PATH : $program_PATH \
         --set PYTHONHOME ${qgis-unwrapped.py} \
-        --set PYTHONPATH $program_PYTHONPATH
+        --set PYTHONPATH $program_PYTHONPATH \
+        --set QT_STYLE_OVERRIDE Fusion
     done
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
```
