From: "pentago" <pentago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.5.0 -> 1.6.0
Date: Mon, 02 Mar 2026 12:45:48 +0000
Message-ID: <490353.c3984186053@nixpkgs.nixlore.dev>
In-Reply-To: <490353@nixpkgs.nixlore.dev>
References: <490353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490353#issuecomment-3984186053
X-GitHub-Login: pentago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BatteredBunny package fails to build on aarch64-darwin due to python3.13-jeepney-0.9 dependency build breaking:

```shell
┏━ 10 Errors:
 ⋮
┃          /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist
┃          /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9
┃        Last 25 log lines:
┃        > Finished creating a wheel...
┃        > Finished executing pypaBuildPhase
┃        > Running phase: pythonRuntimeDepsCheckHook
┃        > Executing pythonRuntimeDepsCheck
┃        > Checking runtime dependencies for jeepney-0.9.0-py3-none-any.whl
┃        > Finished executing pythonRuntimeDepsCheck
┃        > Running phase: installPhase
┃        > Executing pypaInstallPhase
┃        > Successfully installed jeepney-0.9.0-py3-none-any.whl
┃        > Finished executing pypaInstallPhase
┃        > Running phase: pythonOutputDistPhase
┃        > Executing pythonOutputDistPhase
┃        > Finished executing pythonOutputDistPhase
┃        > Running phase: fixupPhase
┃        > checking for references to /nix/var/nix/builds/nix-91159-1809917561/ in /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9...
┃        > patching script interpreter paths in /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9
┃        > stripping (with command strip and flags -S) in  /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9/lib
┃        > checking for references to /nix/var/nix/builds/nix-91159-1809917561/ in /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist...
┃        > patching script interpreter paths in /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist
┃        > Executing pythonRemoveTestsDir
┃        > Finished executing pythonRemoveTestsDir
┃        > Running phase: installCheckPhase
┃        > dbus-daemon[91886]: Failed to start message bus: launchd's environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.
┃        >
┃        > dbus-run-session: EOF reading address from bus daemon
┃        For full logs, run:
┃          nix log /nix/store/676svfcmnsjpcz0pi186yx7528k2b707-python3.13-jeepney-0.9.drv
```

Any idea?
