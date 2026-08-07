From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: fix optional-dependencies.all
Date: Fri, 07 Aug 2026 12:58:34 +0000
Message-ID: <544749.c5217335401@nixpkgs.nixlore.dev>
In-Reply-To: <544749@nixpkgs.nixlore.dev>
References: <544749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544749#issuecomment-5217335401
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, a new regression has arrived, so I cannot currently verify this fix:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A open-webui.tests
[...]
error: Cannot build '/nix/store/ay65zc12979q40bwdcmy2i79xqqkd6vs-python3.14-starsessions-.2.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5hzczr6rk7gkq29iwg3p2cmcl7p1b42b-python3.14-starsessions-.2.2.0-dist
         /nix/store/l02rdiwxdalzmb9hnn5nvjr4pii2ry0h-python3.14-starsessions-.2.2.0
       Last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/l02rdiwxdalzmb9hnn5nvjr4pii2ry0h-python3.14-starsessions-.2.2.0
       > checking for references to /build/ in /nix/store/l02rdiwxdalzmb9hnn5nvjr4pii2ry0h-python3.14-starsessions-.2.2.0...
       > patching script interpreter paths in /nix/store/l02rdiwxdalzmb9hnn5nvjr4pii2ry0h-python3.14-starsessions-.2.2.0
       > stripping (with command strip and flags -S -p) in  /nix/store/l02rdiwxdalzmb9hnn5nvjr4pii2ry0h-python3.14-starsessions-.2.2.0/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/5hzczr6rk7gkq29iwg3p2cmcl7p1b42b-python3.14-starsessions-.2.2.0-dist
       > checking for references to /build/ in /nix/store/5hzczr6rk7gkq29iwg3p2cmcl7p1b42b-python3.14-starsessions-.2.2.0-dist...
       > patching script interpreter paths in /nix/store/5hzczr6rk7gkq29iwg3p2cmcl7p1b42b-python3.14-starsessions-.2.2.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: starsessions
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     from packaging.version import Version; from sys import argv; Version(argv[1]); Version(argv[2])
       >                                                                  ~~~~~~~^^^^^^^^^
       >   File "/nix/store/kmkgj2c2xvjcmh5w17v7gzg2sqvdvyrl-python3.14-packaging-26.2/lib/python3.14/site-packages/packaging/version.py", line 422, in __init__
       >     raise InvalidVersion(f"Invalid version: {version!r}") from None
       > packaging.version.InvalidVersion: Invalid version: '.2.2.0'
       For full logs, run:
         nix-store -l /nix/store/ay65zc12979q40bwdcmy2i79xqqkd6vs-python3.14-starsessions-.2.2.0.drv
building '/nix/store/2gkcasc6r4rjnlazf80gvvy14nvwkhcd-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/qv8z1bwwx9mxigaahbq5izfvfwgpmw6q-unit-systemd-user-sessions.service.drv'...
building '/nix/store/7clifbsd10zksc2ng23rsv75xv2ndzc0-unit-user-.service.drv'...
building '/nix/store/g7kawnjr8fb0l2b5f4w6r4iashwncxj3-unit-user-runtime-dir-.service.drv'...
error: Cannot build '/nix/store/0xyn5llr53sd7v3gnp4a62naz1z3rvs0-open-webui-0.10.2.drv'.
```
