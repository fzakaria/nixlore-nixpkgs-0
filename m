From: "towry" <towry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pyarrow on darwin - possible python bug malloc error
Date: Wed, 19 Nov 2025 02:22:17 +0000
Message-ID: <461396.c3550375680@nixpkgs.nixlore.dev>
In-Reply-To: <461396@nixpkgs.nixlore.dev>
References: <461396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461396#issuecomment-3550375680
X-GitHub-Login: towry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
✗  make rebuild                                                                               10:16:20
esudo darwin-rebuild switch --flake .
ebuilding the system configuration...
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error: Cannot build '/nix/store/vl4ypwj7xnszy1lj0vj1m83bzzh9qqlv-python3.13-pyarrow-20.0.0.drv'.
       Reason: builder failed with exit code 134.
       Output paths:
         /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-python3.13-pyarrow-20.0.0
         /nix/store/kmxbsh1vzhv31z4hxj1751kd6ncahram-python3.13-pyarrow-20.0.0-dist
       Last 25 log lines:
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed pyarrow-20.0.0-cp313-cp313-macosx_14_0_arm64.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > checking for references to /nix/var/nix/builds/nix-9303-2334552350/ in /nix/store/3ciy9xr7sh2q
       > patching script interpreter paths in /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-python3.13-py
       > stripping (with command strip and flags -S) in  /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-py
       > checking for references to /nix/var/nix/builds/nix-9303-2334552350/ in /nix/store/kmxbsh1vzhv3
       > patching script interpreter paths in /nix/store/kmxbsh1vzhv31z4hxj1751kd6ncahram-python3.13-pyarrow-20.0.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pyarrow pyarrow.compute pyarrow.csv pyarrow.dataset pyarrow.feather pyarrow.flight pyarrow.fs pyarrow.json pyarrow.orc pyarrow.parquet
       > python3.13(13092,0x20a7ae080) malloc: *** error for object 0x10b516de0: pointer being freed was not allocated
       > python3.13(13092,0x20a7ae080) malloc: *** set a breakpoint in malloc_error_break to debug
       > /nix/store/cl3z8l3pja2pxcrmvqbwx13x7wbfd94d-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 13092 Abort trap: 6              ( cd "$pythonImportsCheckOutput" && /nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
       For full logs, run:
```
