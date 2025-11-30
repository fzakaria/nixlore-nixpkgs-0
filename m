From: "birkhofflee" <birkhofflee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.sentencepiece 02.1: dependent packages fail with Error 139 on Darwin (checkPhase/importsCheckPhase)
Date: Sun, 30 Nov 2025 16:50:26 +0000
Message-ID: <466092.c3592826084@nixpkgs.nixlore.dev>
In-Reply-To: <466092@nixpkgs.nixlore.dev>
References: <466092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466092#issuecomment-3592826084
X-GitHub-Login: birkhofflee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, [whisperx](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/whisperx/default.nix) is also broken:

```
$ nix run github:NixOS/nixpkgs/nixos-unstable#whisperx -- --help
error: Cannot build '/nix/store/m38jq87cscy1i22di6chryw5p1a3417i-python3.13-speechbrain-1.0.3.drv'.
       Reason: builder failed with exit code 139.
       Output paths:
         /nix/store/25p2rq6q83mz08rx2gww7l9ng33cpwdb-python3.13-speechbrain-1.0.3-dist
         /nix/store/vlx360vndk448i8qp7w513f5mll782kn-python3.13-speechbrain-1.0.3
       Last 25 log lines:
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for speechbrain-1.0.3-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed speechbrain-1.0.3-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > checking for references to /nix/var/nix/builds/nix-54366-2574166112/ in /nix/store/vlx360vndk448i8qp7w513f5mll782kn-python3.13-speechbrain-1.0.3...
       > patching script interpreter paths in /nix/store/vlx360vndk448i8qp7w513f5mll782kn-python3.13-speechbrain-1.0.3
       > stripping (with command strip and flags -S) in  /nix/store/vlx360vndk448i8qp7w513f5mll782kn-python3.13-speechbrain-1.0.3/lib
```
