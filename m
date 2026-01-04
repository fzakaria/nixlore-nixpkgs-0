From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: delete unreproducible __pycache__
Date: Sun, 04 Jan 2026 17:06:05 +0000
Message-ID: <471170.rc2659799583@nixpkgs.nixlore.dev>
In-Reply-To: <471170.rc2659067769@nixpkgs.nixlore.dev>
References: <471170@nixpkgs.nixlore.dev> <471170.rc2659067769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471170#discussion_r2659799583
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
> @@ -69,6 +69,13 @@ python3Packages.buildPythonApplication rec {
> [...]
>    '';
>  
> +  # HACK: To get rid of unreproducible __pycache__ created by pythonImportsCheck.
> +  # See https://github.com/NixOS/nixpkgs/issues/469081
> +  deletePycachePhase = ''
> +    find $out/lib -type d -name __pycache__ -prune -exec rm -vr {} \;
> +  '';
> +  postPhases = [ "deletePycachePhase" ];

The `pythonImportsCheck` is not part of the `installPhase`. It is it's own thing at the very end.
```
[...]
showtime> Running phase: installPhase
[...]
showtime> Running phase: mimeinfoPreFixupPhase
showtime> Running phase: dropIconThemeCache
showtime> Removing /nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1/share/icons/hicolor/icon-theme.cache                                              
showtime> Running phase: gappsWrapperArgsHook
showtime> Running phase: dropIconThemeCache
showtime> Running phase: dropIconThemeCache
showtime> Running phase: fixupPhase                                            
showtime> shrinking RPATHs of ELF executables and libraries in /nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1                                       
showtime> checking for references to /build/ in /nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1...                                                   
showtime> patching script interpreter paths in /nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1                                                       
showtime> stripping (with command strip and flags -S -p) in  /nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1/lib /nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1/bin
showtime> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9   
showtime> wrapping `/nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1/bin/showtime'...                                                                 
showtime> Executing pythonRemoveTestsDir
showtime> Finished executing pythonRemoveTestsDir
showtime> Running phase: installCheckPhase
showtime> no Makefile or custom installCheckPhase, doing nothing
showtime> Running phase: pythonCatchConflictsPhase
showtime> Running phase: pythonRemoveBinBytecodePhase
showtime> Running phase: pythonImportsCheckPhase
showtime> Executing pythonImportsCheckPhase
showtime> Check whether the following modules can be imported: showtime
showtime> Running phase: deletePycachePhase
showtime> removed '/nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1/lib/python3.13/site-packages/showtime/__pycache__/__init__.cpython-313.pyc'       
showtime> removed directory '/nix/store/n768347ffax2b4n809xmgc1rm27yhzry-showtime-49.1/lib/python3.13/site-packages/showtime/__pycache__'
```
